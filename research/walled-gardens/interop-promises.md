# Source Notes: Protocols Promised to Open Up the Web

Accessed 2027-01-01. Quotes were checked against the linked pages or archived copies.

## Semantic Web (2001)

Source: Berners-Lee, Hendler, Lassila, "The Semantic Web," *Scientific American*, May 2001. [Original](https://www.scientificamerican.com/article/the-semantic-web/) (paywalled); [PDF copy](https://www-sop.inria.fr/acacia/cours/essi2006/Scientific%20American_%20Feature%20Article_%20The%20Semantic%20Web_%20May%202001.pdf).

- The article opens with a scenario: Pete and Lucy's software agents find a clinic, check insurance and book appointments across websites. It is close to today's agent pitch.
- "The Semantic Web will bring structure to the meaningful content of Web pages, creating an environment where software agents roaming from page to page can readily carry out sophisticated tasks for users."
- "The real power of the Semantic Web will be realized when people create many programs that collect Web content from diverse sources, process the information and exchange the results with other programs."
- Outcome: the core standards (RDF, OWL) found niche uses. Structured data on the web grew later through schema.org, which serves search engines rather than independent agents.

## SOAP / UDDI web services (2000–2006)

Source: [uddi.org "About UDDI"](http://web.archive.org/web/20020126185738/http://uddi.org:80/about.html), archived January 2002.

- "The UDDI protocol is the building block that will enable businesses to quickly, easily and dynamically find and transact with one another using their preferred applications. Over 220 companies are members of the UDDI community."
- It calls UDDI "the first truly cross-industry effort driven by all major platform and software providers."
- It lists "Making it possible for organizations to quickly discover the right business from millions currently online" among the problems UDDI would solve.
- Outcome: "IBM, Microsoft, and SAP announced they were closing their public UDDI nodes in January 2006." The OASIS committee wound down in 2007 ([Wikipedia](https://en.wikipedia.org/wiki/Web_Services_Discovery)).
- SOAP itself persisted inside enterprises, but the public, discoverable marketplace of services never materialized.

## Microsoft .NET My Services / "Hailstorm" (2001–2002)

Sources: [Microsoft press release](http://web.archive.org/web/20081007140840/http://www.microsoft.com/presspass/press/2001/Mar01/03-19HailstormPR.asp), 2001-03-19 (archived); [Wikipedia](https://en.wikipedia.org/wiki/.NET_My_Services).

- Press release headline: "Microsoft's Bill Gates Previews New 'HailStorm' Technologies to Usher In New Era of More Consistent, Personalized and User-Centric Experiences."
- "'HailStorm' technologies will enable a new world of computing where all the applications, devices and services in an individual's life can work together, on their behalf and under their control."
- Gates: "We believe this innovation will take individual empowerment to a new level, create unprecedented opportunity for the industry and trigger a renewed wave of excitement about the Internet."
- The solutions "will allow different technologies to work together in tandem, saving the individual from acting as the integration point between all the technologies in their life."
- Launch partners: American Express, Click Commerce, eBay, Expedia.com and Groove Networks.
- Announced 2001-03-19: XML web services for user data (calendar, contacts, wallet) that any site or app could use, tied to Passport.
- Abandoned before launch "due to industry concerns related to anti-competitive behavior and end-user privacy."
- This is the reverse case: an incumbent offered to be the hub, and other companies declined to route their data through a competitor.

## OpenSocial (2007–2014)

Sources: Joe Kraus, ["OpenSocial makes the web better"](https://googleblog.blogspot.com/2007/11/opensocial-makes-web-better.html), Google Official Blog, 2007-11-02; [Wikipedia](https://en.wikipedia.org/wiki/OpenSocial).

- The problem statement: "it wasn't one or two social networks doing this, but ten or fifteen. Now, to get on all the social networks a developer has had to customize their application for each one."
- "OpenSocial allows developers to write an application once that will run anywhere that supports the OpenSocial APIs."
- "It's good for developers… It's good for websites, because they can tap into the creativity of the largest possible developer community."
- Launched 2007-11-01 by Google, MySpace and others as "a more open cross-platform alternative to the Facebook Platform."
- The promise was that an app written once would run on any social network that supported it.
- Facebook, the dominant network, never adopted it. The standards work moved to the W3C in December 2014, "thereby dissolving OpenSocial."

## XMPP chat federation (2005–2014)

Sources: Mike Jazayeri, ["Open federation for Google Talk"](https://googleblog.blogspot.com/2006/01/open-federation-for-google-talk.html), Google Official Blog, 2006-01-17; [Wikipedia, XMPP](https://en.wikipedia.org/wiki/XMPP).

- "'Open federation' is technical jargon for when people on different services can talk to each other. For example, email is a federated system."
- "This means you can now talk to millions of users around the world all with a single account on the service provider of your choice."
- "…we hope it will bring us one step closer to making IM and Internet voice calling as ubiquitous as email."
- Google Talk launched on XMPP in 2005 and enabled federation with other servers on 2006-01-17.
- In May 2013, Google announced that Hangouts would drop XMPP server-to-server federation.
- Facebook opened chat to third-party clients via XMPP in February 2010 and dropped support in April 2014.
- Epilogue: in 2024, the EU Digital Markets Act compelled Meta to open WhatsApp and Messenger to limited interoperability. Regulation achieved what the protocol could not.

## Open web APIs and Twitter (2005–2023)

Optimism source: Tim O'Reilly, ["What Is Web 2.0"](http://web.archive.org/web/2009/http://oreilly.com/pub/a/web2/archive/what-is-web-20.html?page=4), 2005 (archived page 4).

- "Think syndication, not coordination. Simple web services, like RSS and REST-based web services, are about syndicating data outwards, not controlling what happens when it gets to the other end of the connection."
- "When commodity components are abundant, you can create value simply by assembling them in novel or effective ways."
- His example: "A new service like housingmaps.com was built simply by snapping together two existing services" (Craigslist and Google Maps).

Closing source: Michael Sippey, ["Changes coming in Version 1.1 of the Twitter API"](http://web.archive.org/web/20120901212357/https://dev.twitter.com/blog/changes-coming-to-twitter-api), 2012-08-16.

- "At the end of June, I wrote about how we're working to deliver a consistent Twitter experience, and how we would soon introduce stricter guidelines about how the Twitter API is used."
- Third-party clients needed Twitter's permission to exceed "100,000 individual user tokens."
- "Nearly eighteen months ago, we gave developers guidance that they should not build client apps that mimic or reproduce the mainstream Twitter consumer client experience."
- Pattern: open APIs fueled growth during the mashup era, then were restricted once third-party apps competed with the platform's own client and ad inventory.

## Voice assistants: Alexa skills (2015) and Google Assistant Conversational Actions (2016–2023)

Optimism source: [Amazon, "Amazon Introduces the Alexa Skills Kit—A Free SDK for Developers"](https://press.aboutamazon.com/2015/6/amazon-introduces-the-alexa-skills-kit-a-free-sdk-for-developers), 2015-06-25.

- "With a few lines of code, developers can easily integrate existing web services with Alexa."
- Greg Hart: "Today, we're making the Alexa Skills Kit available to any developer, maker, or general hobbyist that wants to invent on behalf of customers… We can't wait to see what developers are going to invent with this technology."
- Sample skills included school lunch menus, sprinklers and fantasy baseball.

Closing source: [Google developer docs](https://developers.google.com/assistant/ca-sunset). I couldn't retrieve Google's December 2016 Actions on Google launch post: the old URL 404s and the Wayback Machine rate-limited me.

- "Google is sunsetting Conversational Actions on June 13, 2023, which means these custom experiences for Google Assistant users will no longer be available to users or developers."
- This is the voice-assistant version of "the assistant will use every service for you."

## ChatGPT plugins (2023–2024)

Sources: [OpenAI, "ChatGPT plugins"](https://openai.com/index/chatgpt-plugins/), 2023-03-23; ["Winding down the ChatGPT plugins beta"](http://web.archive.org/web/20240229183626/https://help.openai.com/en/articles/8988022-winding-down-the-chatgpt-plugins-beta), archived 2024-02-29.

- Launch: plugins can be "'eyes and ears' for language models."
- "We expect that open standards will emerge to unify the ways in which applications expose an AI-facing interface. We are working on an early attempt at what such a standard might look like." This anticipates MCP by 20 months. The first plugins came from Expedia, FiscalNote, Instacart, KAYAK, Klarna and others.
- Wind-down: new plugin conversations were disabled on 2024-03-19. "During the plugins beta, the store had a little more than 1,000 plugins available."
- Lifespan: about one year from launch to wind-down. The replacement (GPTs and the GPT Store) was itself of questionable value; see the author's [GPT Store post](../../blog/gpt-store.md).

## MCP (2024–)

Sources: [Anthropic, "Introducing the Model Context Protocol"](https://www.anthropic.com/news/model-context-protocol), 2024-11-25; [MCP intro docs](https://modelcontextprotocol.io/docs/getting-started/intro).

- "It provides a universal, open standard for connecting AI systems with data sources, replacing fragmented integrations with a single protocol."
- "As the ecosystem matures, AI systems will maintain context as they move between different tools and datasets, replacing today's fragmented integrations with a more sustainable architecture."
- "Think of MCP like a USB-C port for AI applications."
- Related: the author's [MCP is a Fad](../../blog/mcp-is-a-fad.md) (2025-12-12).

## Amazon vs. Perplexity Comet (2025)

Sources: [Amazon statement](https://www.aboutamazon.com/news/company-news/amazon-perplexity-comet-statement), 2025-11-04; [Perplexity, "Bullying is not innovation"](https://www.perplexity.ai/hub/blog/bullying-is-not-innovation), 2025-11-04.

- Amazon: "third-party applications that offer to make purchases on behalf of customers from other businesses should operate openly and respect service provider decisions whether or not to participate."
- Amazon cited "the significantly degraded shopping and customer service experience" and repeated requests that Perplexity "remove Amazon from the Comet experience."
- Perplexity: "Amazon wants to block you from using your own AI assistant to shop on their platform." It accused Amazon of being "more interested in serving you ads, sponsored results, and influencing" purchases.
- This is the clearest current case of the gatekeeper deciding. It needed no protocol: the agent drove a normal browser, and the store still said no.
