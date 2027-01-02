# Research Brief: Walled Gardens

**Scope:** Times in computing history when a new protocol or framework was promoted as about to open up the web, and what happened next.

**Bottom line:**
- The same promise recurs about every five years: SOAP/UDDI (2000), Semantic Web (2001), OpenSocial (2007), XMPP federation (2006–10), voice-assistant actions (2016), ChatGPT plugins (2023), MCP (2024).
- The protocols usually worked. They failed where the dominant platform declined to take part or later withdrew: Facebook never adopted OpenSocial, Google and Facebook left XMPP, Twitter restricted its API, and Amazon objected to agents.
- Counterexamples that opened platforms were imposed from outside, e.g. the EU's DMA forcing Meta toward messaging interoperability in 2024.

---

## The promise, by era

| Year | Technology | What was promised | What happened |
|---|---|---|---|
| 2000 | SOAP + UDDI | A public registry where businesses "find and transact with one another" | IBM, Microsoft and SAP closed the public registry in January 2006 |
| 2001 | Semantic Web | Agents "roaming from page to page" doing tasks for users | Niche use; structured data survived as schema.org for search engines |
| 2001 | MS Hailstorm | Shared user data across any site, through Microsoft | Abandoned by 2002 over antitrust and privacy concerns |
| 2007 | OpenSocial | Write once, run on any social network | Facebook never joined; folded into W3C in 2014 |
| 2006–10 | XMPP federation | Chat across providers | Google dropped federation (2013); Facebook dropped XMPP (2014) |
| 2006–12 | Open web APIs | Mashups on top of platform data | Twitter capped third-party clients at 100k users (2012) |
| 2015–16 | Alexa skills / Assistant actions | The assistant uses every service for you | Google shut Conversational Actions, June 2023 |
| 2023 | ChatGPT plugins | "Eyes and ears" for models; Expedia, Instacart, KAYAK at launch | About 1,000 plugins; wound down March 2024 |
| 2024 | MCP | "USB-C port for AI applications" | Ongoing |

**Optimism of the time (one pull quote per era):**
- **UDDI, c. 2001:** "The UDDI protocol is the building block that will enable businesses to quickly, easily and dynamically find and transact with one another." (uddi.org)
- **Semantic Web, 2001:** "…an environment where software agents roaming from page to page can readily carry out sophisticated tasks for users." (Berners-Lee et al., *Scientific American*)
- **Hailstorm, 2001:** "We believe this innovation will take individual empowerment to a new level, create unprecedented opportunity for the industry and trigger a renewed wave of excitement about the Internet." (Bill Gates). The release promised to save people "from acting as the integration point between all the technologies in their life."
- **Open web APIs, 2005:** "Think syndication, not coordination." (Tim O'Reilly, "What Is Web 2.0"). His example mashup, housingmaps.com, combined Craigslist listings with Google Maps.
- **XMPP federation, 2006:** "You can now talk to millions of users around the world all with a single account on the service provider of your choice." (Google, "Open federation for Google Talk")
- **OpenSocial, 2007:** "OpenSocial allows developers to write an application once that will run anywhere that supports the OpenSocial APIs." (Google)
- **Alexa Skills Kit, 2015:** "We can't wait to see what developers are going to invent with this technology." (Greg Hart, Amazon)
- **ChatGPT plugins, 2023:** "We expect that open standards will emerge to unify the ways in which applications expose an AI-facing interface." (OpenAI)
- **MCP, 2024:** "It provides a universal, open standard for connecting AI systems with data sources, replacing fragmented integrations with a single protocol." (Anthropic)

**Recurring framing:** OpenSocial (2007) and MCP (2024) diagnose the same problem. OpenSocial said developers had to integrate with "ten or fifteen" social networks; MCP said "every new data source requires its own custom implementation." Expedia was a launch partner for both Hailstorm (2001) and ChatGPT plugins (2023).

**Sources:** [source notes](interop-promises.md)

---

## Why it failed: platforms decide, not protocols

**Finding:** Gatekeepers opted out when interoperability threatened their own client, ads or data. It was not a technical failure.

- **Twitter, 2012:** restrictions were justified as delivering "a consistent Twitter experience." Developers had already been told not to "mimic or reproduce the mainstream Twitter consumer client experience."
- **Amazon, 2025:** Amazon's agent dispute needed no protocol at all. Comet drove a normal browser, and Amazon still demanded removal. Agents "should operate openly and respect service provider decisions whether or not to participate."
- **Perplexity's counterclaim:** Amazon is "more interested in serving you ads, sponsored results" than in easier shopping.
- **Hailstorm, 2001:** the inverse. When an incumbent offered to be the hub, everyone else refused.

**Sources:** [Twitter 2012](http://web.archive.org/web/20120901212357/https://dev.twitter.com/blog/changes-coming-to-twitter-api), [Amazon statement](https://www.aboutamazon.com/news/company-news/amazon-perplexity-comet-statement), [Perplexity](https://www.perplexity.ai/hub/blog/bullying-is-not-innovation)

---

## AI-agent precedents specifically

**Finding:** "An assistant that uses every service for you" has been pitched at least three times before MCP, and each ended when the services or the platform pulled back.

- **Semantic Web, 2001:** Pete and Lucy's agents book clinic appointments across sites. That is essentially today's agent demo.
- **Google Assistant, 2016–2023:** Conversational Actions ran about six years before being sunset.
- **ChatGPT plugins, 2023–2024:** about one year from launch to wind-down, replaced by GPTs.

**Caveat:** MCP differs in one way: the integrator writes the server, so it doesn't require the platform's cooperation. But, as with Comet, platforms can still block access or take legal action.

---

## Open Questions

- Which platforms have shipped official MCP servers, and do they expose purchase or transaction actions or only read-only data?
- Has Amazon v. Perplexity produced a ruling? Its outcome sets the terms for agents on closed platforms.
- Counter-case to check: open banking (PSD2, the US CFPB 1033 rule), where regulation forced API access. Did it work?
