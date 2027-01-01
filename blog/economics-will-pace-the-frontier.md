---
title: Economics Will Pace the Frontier
date: 2026-12-29
authors: [tom]
image: /social-cards/economics-will-pace-the-frontier.png
draft: true
---

The business model of a frontier AI lab is roughly:

1. Spend an ocean of money to train a model far more powerful than predecessors.
2. The new model can do work that predecessors couldn't.
3. Customers abandon old models for your new one, spending more per token and/or using more tokens than before.
4. This looks like unbounded growth! Raise a new ocean of capital.
5. Repeat until humans are extinct.

But let's say you're a frontier lab selling models to a bank with 100 programmers. You release a new model, _Really-Smart-Model_, which can do all the programming tasks the bank needs with only 50 programmers. Great stuff!

Next you train an even smarter model, _Super-Genius-Model_. It costs 2x as much as _Really-Smart-Model_, but is also 2x as intelligent. What's your pitch to the bank? "I know _Really-Smart-Model_ is doing a great job, but how would you like to have a math super genius model do the same work at 2x the price?"

{/* truncate */}

Maybe the bank could do all its work with only 25 programmers rather than 50, but returns diminish: at some point, work done by good-enough models and more humans is more cost-efficient than smarter models guided by fewer humans.

The problem for frontier labs is that their customers _run out of tasks that models can't do_. If a model can capably do a task for a company, _that company does not need a stronger model for that task_:

![Models remove future addressable market](/diagrams/economics-will-pace-the-frontier/tasks.png)

The slow adoption of Fable indicates this process has already begun. When Opus was released, customers steadily shifted to it from Sonnet[^1]. Opus could do things Sonnet couldn't, so customers bought more Opus tokens than they had Sonnet tokens, even though Opus tokens are more expensive.

Fable is _better_ at coding than Opus—it easily beats Opus on SWE benchmarks. Even so, customers have largely declined to upgrade:

![Line chart of each model's OpenRouter tokens as a percentage of its predecessor's tokens over the first 29 weeks after launch. Opus rises from 20% of Sonnet's tokens in week 1 to over 100% by week 22 and 176% by week 29. Fable peaks at 32% of Opus's tokens in week 15 and is at 9% in week 29.](/diagrams/economics-will-pace-the-frontier/tier-adoption/chart.png)

If the market for higher-intelligence models dries up, frontier labs can make money selling small, more efficient models. Anthropic and OpenAI quickly responded to the release of [Jev](https://typesafe.ai/blog/introducing-system-one-models-and-jev) by releasing cheaper versions of Haiku and Luna, respectively.

But releasing cheaper, more efficient (i.e., revenue-_decreasing_) models while competing with free open-weight models will not maintain trillion-dollar valuations, nor will it supply the oceans of funding needed to train ever more powerful models.

Enterprise revenue growth (realized and projected) is fast evaporating as a driver for frontier lab funding. It's unclear what, if anything, replaces it.

[^1]: Data from [OpenRouter](https://openrouter.ai/anthropic).
