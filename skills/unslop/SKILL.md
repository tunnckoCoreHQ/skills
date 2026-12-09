---
name: unslop
description: Cut AI tells from any writing.
---

# Unslop

Edit text to remove AI patterns. Scan for the patterns below, then rewrite. Preserve meaning and match the intended tone.

Rule numbers are stable ids that other skills cite. A removed rule leaves a gap.

3. No trailing "-ing" phrases that add no fact ("highlighting...", "ensuring...").
5. No vague attributions ("experts believe"). Name the source or delete.
7. No AI vocabulary: additionally, crucial, delve, enhance, foster, landscape, pivotal, showcase, testament, underscore, vibrant.
8. Say "is" or "has", not "serves as", "stands as", "boasts", "features".
9. No "not just X, but Y". State the point.
10. Don't force ideas into threes.
11. One name per thing. Repeat it.
12. No "from X to Y" unless X and Y sit on a real scale.
13. No em dashes, en dashes, or hyphens used as dashes, and no parentheses in their place. Use a period or a comma.
14. A colon goes before a list or an example, never mid-sentence as a connector.
15. Don't bold every proper noun or acronym.
16. Use bold titles (or `##` / headings) when multiple paragraphs in same category or topic, plus bold lead-in on each paragraph. If the idea is simple and needs only one paragraph, choose title OR bold lead-in, not both.
16. Bold lead-ins in paragraphs, that ends in a period, and adds new detail is fine. No bold label and colon that restates its line.
  + BAD: `**Performance:** Performance improved...`
  + BAD: `**Alchemy.** Alchemy manages...`
  + BAD: `**Depot CI.** Depot CI runs checks, deploys, and...`
  + BAD: `**Changesets.** Changesets handles...`
  + BAD: `**Accounts.** Accounts is a separate...`
  + GOOD: `**Site and issuer.** The public site is...`
  + GOOD: `**Security:** End to end encryption is done...` - good in lists.
  + GOOD: `**Why this matters.** CI opens and updates the Changesets...`
  + GOOD: `**One-time setup.** The agent creates the repo...`
  + GOOD: `**Calibration.** A planted wrong answer that the check must reject under the named law. A property without a calibration does not compile.`
  + A bold lead-in that ends in a period and adds new detail is fine.
17. Sentence case headings.
18. No decorative emojis.
19. Straight quotes.
20. No chatbot phrases ("I hope this helps!", "Let me know if...").
22. No praise or agreement openers. Respond directly.
23. Cut filler. "In order to" becomes "to". Delete "it is important to note that".
24. One hedge at most: "may".
25. No generic conclusions. State specific plans or facts.
26. No abstract metaphor nouns: substrate, wedge, vector, nexus, primitive, harness, surface, scaffolding, paradigm, ratchet, north star, flywheel. Use the concrete word.
27. Say what it does, not how it feels. Name the mechanism or the number. Cut a sentence that could appear unchanged in another project's docs.
28. One idea per sentence. Split a sentence the reader has to reread.
29. Active voice. Name the actor unless it is unknown or doesn't matter.
30. Cut adverbs or use a stronger verb. Give the number.
31. Use the plain word: "use", not "utilize" or "leverage".
32. No metaphor, aphorism, personified code, or figurative verb where a literal phrase exists.
33. Write whole sentences with their articles and verbs. Spell out arrows and abbreviations.
