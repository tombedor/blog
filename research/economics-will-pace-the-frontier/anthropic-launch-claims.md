# Source Notes: Anthropic Launch Claims, Opus 4.5 and Fable 5

Accessed 2026-12-29.

## Claude Opus 4.5 (2025-11-24)

Source: https://www.anthropic.com/news/claude-opus-4-5

Framing: coding comes first in the headline claim.

- "the best model in the world for coding, agents, and computer use."
- "They said that tasks that were near-impossible for Sonnet 4.5 just a few weeks ago are now within reach. Overall, our testers told us that Opus 4.5 just 'gets it.'"
- "Set to a medium effort level, Opus 4.5 matches Sonnet 4.5's best score on SWE-bench Verified, but uses 76% fewer output tokens. At its highest effort level, Opus 4.5 exceeds Sonnet 4.5 performance by 4.3 percentage points—while using 48% fewer tokens."
- "Opus 4.5 can solve challenging coding problems with ease with a 10.6% jump over Sonnet 4.5 on Aider Polyglot."
- Anthropic's take-home exam: Opus 4.5 "scored higher than any human candidate ever" within the 2-hour limit. This used parallel test-time compute (footnote).

Benchmark chart, SWE-bench Verified: Opus 4.5 80.9%, Sonnet 4.5 77.2%, Opus 4.1 74.5%.

Customer quotes on the page:

- Factory (Eno Reyes, CTO): "performs exceedingly well across difficult coding tasks, showcasing long-term goal-directed behavior."
- Shopify (Paulo Arruda, Staff Engineer): "A clear step forward from Sonnet 4.5."
- JetBrains: "outperforms Sonnet 4.5 across all benchmarks. It requires fewer steps to solve tasks and uses fewer tokens as a result."
- Warp: "On Terminal Bench it delivered a 15% improvement over Sonnet 4.5."

Pricing and limits: $5/$25 per million tokens, against $3/$15 for Sonnet 4.5. Anthropic removed Opus-specific caps in Claude apps and said Max users would get "roughly the same number of Opus tokens as you previously had with Sonnet."

## Claude Fable 5 (2026-06-09)

Source: https://www.anthropic.com/news/claude-fable-5-mythos-5

Framing: a general capability jump. Coding is one area among several, and the cyber safeguards get much of the page.

- "Fable 5's capabilities exceed those of any model we've ever made generally available. It is state-of-the-art on nearly all tested benchmarks of AI capability, showing exceptional performance in software engineering, knowledge work, vision, scientific research, and many other areas."
- "The longer and more complex the task, the larger Fable 5's lead over our other models."
- "Stripe reported that Fable 5 compressed months of engineering into days. In a 50-million-line Ruby codebase, the model performed a codebase-wide migration in a day that would otherwise have taken a whole team over two months by hand."
- "on Cognition's FrontierCode evaluation ... Fable 5 scores highest among frontier models, even at medium effort."
- Safeguards route some queries to Opus 4.8 and "trigger, on average, in less than 5% of sessions."

Benchmark table, Fable 5 vs. Opus 4.8. Where Mythos 5 and Fable 5 differ, the table shows the higher score. Starred scores come from Mythos, and Fable "performs closer to Claude Opus 4.8 due to fallbacks":

| Benchmark | Fable/Mythos 5 | Opus 4.8 |
|---|---|---|
| SWE-Bench Pro | 80.3% | 69.2% |
| FrontierCode (Diamond), xhigh | 29.3% | 13.4% |
| Terminal-Bench 2.1 | 88.0%* | 82.7% |
| OSWorld-Verified | 85.0% | 83.4% |
| GDPval-AA (Elo) | 1932 | 1890 |

Customer quotes on the page:

- Cursor (Michael Truell): "It's opened up a class of long-horizon problems that were out of reach for earlier models."
- GitHub (Mario Rodriguez): "a real step forward for the developers GitHub serves ... took on complex, long-horizon coding tasks with a level of autonomy and reliability that exceeded previous benchmarks."
- Figma (Matt Colyer): "These are the strongest results of any Claude model we've had the opportunity to test. Claude Fable 5 is a clear step forward on agentic coding and prototyping."
- Lovable (Fabian Hedin): "Apps that took a hundred prompts a year ago, it now one-shots."
- Cognition (Scott Wu): "the highest-scoring model on FrontierBench, Cognition's frontier coding eval." The Anthropic body text calls the same eval "FrontierCode."
- iGent (Sean Ward): "Claude Fable 5's reasoning is a clear step beyond Opus 4.8."

Pricing: $10/$50 per million tokens, or 2x Opus 4.8.

## Caveats

- Customer names are matched to quotes by the order of logos on each page, because the logos are images.
- The headline coding benchmarks differ. Opus 4.5 used SWE-bench Verified, which was near saturation. Fable 5 used SWE-Bench Pro and FrontierCode, which have more headroom. Gaps in percentage points are not directly comparable.
