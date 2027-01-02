#!/usr/bin/env node
// Finds Hacker News submissions of blog posts and writes the most-discussed
// thread per post to src/data/hackerNewsThreads.json, which drives the
// "Discussion on Hacker News" link in the post footer.
//
// Only threads with at least one comment are kept: HN archives threads after
// about two weeks, so an empty old thread has nothing to read or join.
//
// Usage: node scripts/find-hn-threads.mjs

import {readdir, writeFile} from 'node:fs/promises';
import path from 'node:path';
import {fileURLToPath} from 'node:url';

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const BLOG_DIR = path.join(ROOT, 'blog');
const OUTPUT = path.join(ROOT, 'src', 'data', 'hackerNewsThreads.json');
const DOMAINS = ['tombedor.dev', 'tombedor.github.io'];

async function fetchJson(url) {
  const response = await fetch(url);
  if (!response.ok) throw new Error(`${response.status} fetching ${url}`);
  return response.json();
}

async function searchSubmissions(domain) {
  const hits = [];
  for (let page = 0; ; page++) {
    const url =
      'https://hn.algolia.com/api/v1/search_by_date?tags=story&restrictSearchableAttributes=url' +
      `&hitsPerPage=100&page=${page}&query=${encodeURIComponent(domain)}`;
    const data = await fetchJson(url);
    hits.push(...data.hits);
    if (page + 1 >= data.nbPages) return hits;
  }
}

// https://tombedor.dev/mcp-is-a-fad/ -> mcp-is-a-fad
// https://tombedor.github.io/career/2024/02/03/advice-for-new-grads.html -> advice-for-new-grads
function slugFromUrl(rawUrl) {
  try {
    const segments = new URL(rawUrl).pathname.split('/').filter(Boolean);
    return segments.at(-1)?.replace(/\.html$/, '') ?? null;
  } catch {
    return null;
  }
}

const slugs = new Set(
  (await readdir(BLOG_DIR))
    .filter((file) => /\.mdx?$/.test(file))
    .map((file) => file.replace(/\.mdx?$/, '')),
);

const submissions = (await Promise.all(DOMAINS.map(searchSubmissions))).flat();

const best = {};
for (const hit of submissions) {
  const slug = slugFromUrl(hit.url ?? '');
  if (!slug || !slugs.has(slug)) continue;
  // Use the live item for current comment counts and dead/deleted status.
  const item = await fetchJson(`https://hacker-news.firebaseio.com/v0/item/${hit.objectID}.json`);
  if (!item || item.dead || item.deleted) continue;
  const comments = item.descendants ?? 0;
  if (comments < 1) continue;
  if (!best[slug] || comments > best[slug].comments) {
    best[slug] = {id: item.id, comments};
  }
}

const sorted = Object.fromEntries(Object.entries(best).sort(([a], [b]) => a.localeCompare(b)));
await writeFile(OUTPUT, `${JSON.stringify(sorted, null, 2)}\n`);
console.log(`Found ${submissions.length} submissions; wrote ${Object.keys(sorted).length} threads to ${path.relative(ROOT, OUTPUT)}`);
