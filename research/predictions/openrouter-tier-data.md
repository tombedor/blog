# Source Notes: OpenRouter Claude Tier Data

Accessed 2026-12-29.

## Token shares

Source: the daily per-model token chart embedded in https://openrouter.ai/anthropic, which covers about 90 days. Earlier periods come from archived copies:

- [2026-01-06](http://web.archive.org/web/20260106102652/https://openrouter.ai/anthropic)
- [2026-06-16](http://web.archive.org/web/20260616145602/https://openrouter.ai/anthropic)
- [2026-10-02](http://web.archive.org/web/20261002085858/https://openrouter.ai/anthropic)
- [2026-11-20](http://web.archive.org/web/20261120045455/https://openrouter.ai/anthropic)

Method: sum tokens by model family. Launch comparisons use 7-day windows starting on launch day. The [CSV](openrouter-claude-tier-share.csv) uses calendar weeks starting Monday, so its figures differ slightly.

Chart: `static/diagrams/predictions/tier-adoption/`. It plots the launch-aligned weeks and leaves out any week with fewer than 3 days of data: Opus weeks 7-16 and Fable weeks 2-3. Opus week 17 covers 5 days and Fable week 4 covers 3 days.

Limits:

- No data for about 2026-01-07 to 03-17 and 06-17 to 07-03. `days_covered` marks partial weeks.
- The chart names only the top models each day and groups the rest as "Others" (up to about 3% of tokens). A small Fable share can be understated.
- Tokens are mostly input, including cached input, so they are not a measure of value.

## Spend shares

Source: the "closed-model frontier race" chart in https://openrouter.ai/state-of-ai-2026.json (data through 2026-11-30).

Percent of spend across Anthropic, OpenAI, Google and xAI, summed by Claude family:

| Month | Fable | Opus | Sonnet | Haiku |
|---|---|---|---|---|
| 2025-11 | 0 | 6.7 | 44.8 | 2.0 |
| 2025-12 | 0 | 18.2 | 33.0 | 2.1 |
| 2026-01 | 0 | 28.6 | 28.8 | 1.6 |
| 2026-02 | 0 | 31.4 | 26.5 | 2.0 |
| 2026-03 | 0 | 29.3 | 27.9 | 2.2 |
| 2026-04 | 0 | 35.6 | 25.8 | 1.8 |
| 2026-05 | 0 | 42.6 | 21.1 | 1.5 |
| 2026-06 | 1.7 | 50.6 | 14.5 | 1.1 |
| 2026-07 | 6.7 | 42.5 | 12.3 | 0.9 |
| 2026-08 | 7.0 | 31.9 | 12.5 | 1.1 |
| 2026-09 | 7.1 | 20.8 | 11.4 | 1.0 |
| 2026-10 | 3.6 | 32.0 | 14.3 | 0.7 |
| 2026-11 | 5.9 | 25.2 | 11.3 | 0.5 |

Models below 2% in every month are grouped as "Other Anthropic" and left out, so family totals are slightly low.

## Useful quote

"Opus grew from 30% to 47% of Anthropic's tokens (and even pricier Fable took 6%). However, cost-effective Haiku also more than doubled from 11% to 24%." (OpenRouter, State of AI 2026)

## Availability and price

- [Fable 5 launch](https://www.anthropic.com/news/claude-fable-5-mythos-5): $10/$50 per million input/output tokens.
- [Suspension statement](https://www.anthropic.com/news/fable-mythos-access), 2026-06-12. [Restrictions lifted](https://twitter.com/AnthropicAI/status/2072106151890809341), 2026-06-30.
- [Fable 5.2 launch](https://www.anthropic.com/claude-fable-and-mythos-5-2): $8/$40, against $4/$20 for Opus 5.5.
- [Plan limits](https://support.claude.com/en/articles/15424964-claude-fable-5-promotional-access): up to 50% of weekly limits on Max, Ultra and premium seats; usage credits on Pro and standard seats.
