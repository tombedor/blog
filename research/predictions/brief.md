# Research Brief: Are Buyers Moving From Opus To Fable?

**Scope:** Compare uptake of Fable over Opus with earlier step-ups between Claude tiers, for the frontier-economics section of the predictions post.

**Bottom line:**
- On OpenRouter, Opus overtook Sonnet about five months after Opus 4.5 launched. Fable has not come close to overtaking Opus in its first 29 weeks.
- Fable is not negligible: it is a small share of tokens but a larger share of spend.
- The evidence fits "Opus is good enough for most work", but does not prove it. Price, a government-ordered suspension, and plan limits also held Fable back.

---

## Fable over Opus vs. Opus over Sonnet

**Finding:** Fable's uptake is slower and has reversed twice. Opus's rise was mostly steady.

![Line chart of token share by weeks since launch. Opus rises from 17% to 64% of Opus plus Sonnet tokens. Fable peaks at 24% of Fable plus Opus tokens in week 15 and ends at 9%.](../../static/diagrams/predictions/tier-adoption/chart.png)

Higher tier's share of the two tiers' combined OpenRouter **tokens**:

| Weeks since launch | Opus vs. Sonnet (Opus 4.5, 2025-11-24) | Fable vs. Opus (Fable 5, 2026-06-09) |
|---|---|---|
| 1 | 17% | 6% (suspended on day 4) |
| 5 | 30% | 8% |
| 20 | 46% | 4% |
| 25 | 56% | 13% |
| 29 | 64% | 9% |

Same measure for **spend**, by calendar month after launch:

| Months after launch month | Opus vs. Sonnet | Fable vs. Opus |
|---|---|---|
| 1 | 36% | 14% |
| 3 | 54% | 25% |
| 5 | 58% | 19% |

- Fable peaked at 24% of Fable + Opus tokens in mid-September, after Fable 5.1. It fell to about 4% within weeks of the cheaper Opus 5.5 launch (2026-09-22).
- It recovered to 16% in December after Fable 5.2, then slipped again around the Opus 5.6 launch (2026-12-21).

**Sources:** [source notes](openrouter-tier-data.md), [weekly data](openrouter-claude-tier-share.csv), [OpenRouter State of AI 2026](https://openrouter.ai/state-of-ai/2026)

**Caveats:**
- Fable was offline from June 12 until about July 1 under a [US export-control directive](https://www.anthropic.com/news/fable-mythos-access).
- The price step is larger: Fable 5 listed at 2x Opus 4.8; Opus 4.5 listed at 1.67x Sonnet 4.5.
- OpenRouter skews toward individual developers and misses Claude subscriptions and direct API use. Subscriptions also [limit Fable use](https://support.claude.com/en/articles/15424964-claude-fable-5-promotional-access).

---

## Sonnet over Haiku

**Finding:** There is no comparable step-up to measure. Sonnet already dominated when the data starts, and Haiku has since gained tokens.

- Sonnet was 82% of closed-model spend in December 2024; Haiku was 2%.
- Haiku rose from 1% of Claude tokens in early October 2025 to 22% in late December 2026. Most of the gain followed Haiku 5.5, listed at $0.10/$0.50 per million tokens against $1/$5 for Haiku 4.5.
- Demand is growing at the cheap end as well as in the Opus tier.

**Sources:** [source notes](openrouter-tier-data.md)

---

## Counterpoint: enterprises are trading up

**Finding:** Menlo's survey shows enterprises moving to frontier models, but does not separate Fable from Opus.

- Frontier models rose from 18% to 42% of enterprise tokens, and from 35% to 63% of spend, from Q3 2025 to Q3 2026.
- Menlo names Opus 5.5 and GPT-6 Astra, not Fable, as today's most popular models. Astra lists at $10/$60, so buyers do pay Fable-level prices.

**Pull quote:** "Buyers are trading up from less expensive models." (Menlo Ventures)

**Source:** [Menlo Ventures, 2026 State of Enterprise AI](https://menlovc.com/perspective/2026-the-state-of-enterprise-ai/)

**Caveats:** Survey of nearly 400 US decision-makers. Menlo is an Anthropic investor. Its "frontier" tier changed between years: Sonnet 4.5 counted in 2025, but Sonnet models do not in 2026.

---

## Open Questions

- What is Fable's share inside Claude Code and direct API use? No public figure found; the search was not exhaustive.
- Would Fable overtake Opus at the same price? No source here tests that.
