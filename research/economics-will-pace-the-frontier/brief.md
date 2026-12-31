# Research Brief: Economics Will Pace the Frontier

**Scope:** (1) Compare how quickly buyers moved from Sonnet to Opus with how quickly they moved from Opus to Fable. (2) Compare how Anthropic pitched each step up for coding.

**Bottom line:**
- On OpenRouter, Opus overtook Sonnet about five months after Opus 4.5 launched. In 29 weeks, Fable has peaked at 24% of Fable + Opus tokens and is now at about 9%.
- Anthropic's own coding benchmarks show a *larger* step from Opus 4.8 to Fable 5 than from Sonnet 4.5 to Opus 4.5. Buyers still moved more slowly.
- Opus 4.5 was pitched mainly as a coding model. Fable 5 was pitched as a general jump, with coding as one area among several.

---

## Adoption: Opus over Sonnet vs. Fable over Opus

![Line chart of token share by weeks since launch. Opus rises from 17% to 64% of Opus plus Sonnet tokens. Fable peaks at 24% of Fable plus Opus tokens in week 15 and ends at 9%.](../../static/diagrams/economics-will-pace-the-frontier/tier-adoption/chart.png)

| Weeks since launch | Opus share of Opus + Sonnet | Fable share of Fable + Opus |
|---|---|---|
| 1 | 17% | 6% (suspended on day 4) |
| 5 | 30% | 8% |
| 20 | 46% | 4% |
| 29 | 64% | 9% |

- Spend tells the same story, though Fable does better: 14% → 25% → 19% of Fable + Opus spend at 1, 3 and 5 months, against 36% → 54% → 58% for Opus over Sonnet.
- **Confounds:** Fable was suspended for about three weeks under a US export-control directive. Its price step was bigger (2x Opus 4.8, against 1.67x Sonnet 4.5). Subscription plans limit Fable use. OpenRouter skews toward individual developers.

**Whole-mix chart** (used in the post): `static/diagrams/economics-will-pace-the-frontier/claude-token-mix/`.
- Weekly share of Claude tokens by family, from the weekly CSV.
- "Other" (≤3%) is dropped and the four families are renormalized to 100%.
- Weeks with fewer than 3 days of data are left blank: 2026-01-05 to 03-09 and 06-15 to 06-29.

**Sources:** [tier data notes](../predictions/openrouter-tier-data.md), [weekly CSV](../predictions/openrouter-claude-tier-share.csv), [chart source](../../static/diagrams/economics-will-pace-the-frontier/tier-adoption/)

---

## Was Opus 4.5 pitched as a much better coder than Sonnet 4.5?

**Finding:** Yes, as the headline. Benchmark gains were modest; most of the pitch was about reliability and token efficiency.

- SWE-bench Verified: Opus 4.5 80.9% vs. Sonnet 4.5 77.2% (+3.7 points). Aider Polyglot: +10.6%.
- **Pull quote:** "the best model in the world for coding, agents, and computer use."
- **Pull quote:** "tasks that were near-impossible for Sonnet 4.5 just a few weeks ago are now within reach. Overall, our testers told us that Opus 4.5 just 'gets it.'"
- **Pull quote:** Opus 4.5 at medium effort "matches Sonnet 4.5's best score on SWE-bench Verified, but uses 76% fewer output tokens."
- **Pull quote (Shopify):** "A clear step forward from Sonnet 4.5."

**Source:** [Introducing Claude Opus 4.5](https://www.anthropic.com/news/claude-opus-4-5)

## Was Fable 5 pitched as a much better coder than Opus?

**Finding:** Yes, with larger claimed gains, but coding shares the pitch with knowledge work, vision, science and cyber safeguards.

- SWE-Bench Pro: 80.3% vs. Opus 4.8's 69.2% (+11.1 points). FrontierCode Diamond: 29.3% vs. 13.4% (2.2x). Terminal-Bench 2.1: 88.0%\* vs. 82.7%. \*Mythos score; Fable's is lower because of fallbacks.
- **Pull quote:** "state-of-the-art on nearly all tested benchmarks of AI capability, showing exceptional performance in software engineering, knowledge work, vision, scientific research, and many other areas."
- **Pull quote:** "The longer and more complex the task, the larger Fable 5's lead over our other models."
- **Pull quote (Stripe, via Anthropic):** "Fable 5 compressed months of engineering into days."
- **Pull quote (Lovable):** "Apps that took a hundred prompts a year ago, it now one-shots."

**Source:** [Claude Fable 5 and Mythos 5](https://www.anthropic.com/news/claude-fable-5-mythos-5)

**Caveat:** The benchmarks differ. SWE-bench Verified was near saturation, so gaps in percentage points are not directly comparable.

---

## Sources

- [Anthropic launch claims: full quotes and benchmark tables](anthropic-launch-claims.md)
- [OpenRouter tier data notes](../predictions/openrouter-tier-data.md) (shared with the predictions post)
