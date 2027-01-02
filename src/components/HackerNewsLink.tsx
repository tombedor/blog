import React from 'react';
import threads from '@site/src/data/hackerNewsThreads.json';
import {track} from '@site/src/analytics';
import styles from './HackerNewsLink.module.css';

// Regenerate the thread list with: npm run find:hn-threads
const hackerNewsThreads: Record<string, {id: number; comments: number}> = threads;

function slugFromPermalink(permalink: string): string {
  return permalink.split('/').filter(Boolean).at(-1) ?? '';
}

export default function HackerNewsLink({permalink}: {permalink: string}): React.JSX.Element | null {
  const slug = slugFromPermalink(permalink);
  const thread = hackerNewsThreads[slug];
  if (!thread) {
    return null;
  }

  const commentLabel = `${thread.comments} ${thread.comments === 1 ? 'comment' : 'comments'}`;

  return (
    <div className={styles.container}>
      <a
        className={styles.link}
        href={`https://news.ycombinator.com/item?id=${thread.id}`}
        target="_blank"
        rel="noopener noreferrer"
        onClick={() => track('hn-discuss-click', {slug, comments: thread.comments})}
      >
        <span className={styles.logo} aria-hidden="true">Y</span>
        Discussion on Hacker News
        <span className={styles.count}>{commentLabel}</span>
      </a>
    </div>
  );
}
