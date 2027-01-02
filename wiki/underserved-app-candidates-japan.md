---
title: Underserved App Candidates in Japan (Deadline-Driven Niches)
updated: 2027-01-02
tags: [market-research, mobile-apps, japan, pricing]
sources: [../sources/niche-app-survey-2026-12.md, ../sources/food-allergy-home-intake.md, ../sources/disabled-child-procedures.md, ../sources/family-guardian-reports.md, ../sources/family-guardian-tools-2026-12.md, ../sources/parent-care-apps-2026-12.md, ../sources/wedding-planning-apps-2026-12.md, ../sources/party-organiser-apps-2026-12.md, ../sources/household-finance-apps-2026-12.md]
---

# Underserved App Candidates in Japan (Deadline-Driven Niches)

Question: which narrow Japanese markets have weak competition, a clear cost for doing
nothing, and work that a chat assistant does not finish (monitoring, evidence, several people)?

**Answer (December 2026):** no candidate is ready to build. Three of fifteen pass the
competition gate, and each has a serious weakness: home intake for food allergy (medical
regulation), paperwork for families of disabled children (nobody found paying), and a parent's
contracts (rarely repeated). Family guardian reports passed at first but failed a closer look,
which found a free official Excel set, a free preview app and a ¥990/mo bank service.

## Scores

Seven criteria, 1 to 5 each. Scores are judgments on the sources. Market size is capped at 2 where the
number of potential buyers is unknown. A candidate passes only if "Gap" (weak competition) is 3 or more.

| Candidate | Market | Gap | Pays | Recurs | Software solves it | Solo build | Reach | Total |
|---|---|---|---|---|---|---|---|---|
| **Food allergy home intake** | 2 | 4 | 3 | 5 | 4 | 3 | 3 | 24 |
| **Disabled child paperwork** | 3 | 3 | 3 | 3 | 3 | 4 | 3 | 22 |
| **Parent's contracts** | 2 | 3 | 3 | 2 | 2 | 4 | 3 | 19 |
| Ticket lottery deadlines | 2 | 1 | 5 | 5 | 5 | 5 | 3 | 26 |
| Parent's hospital visits | 3 | 2 | 4 | 4 | 4 | 4 | 3 | 24 |
| Drone flight logs | 2 | 1 | 5 | 4 | 5 | 4 | 3 | 24 |
| Breeder ledgers | 2 | 2 | 5 | 5 | 4 | 3 | 3 | 24 |
| Co-parenting after divorce | 2 | 2 | 5 | 5 | 3 | 3 | 2 | 22 |
| Entrance exam deadlines | 2 | 2 | 4 | 1 | 5 | 5 | 3 | 22 |
| Ammunition ledger | 2 | 2 | 2 | 4 | 5 | 4 | 3 | 22 |
| Condominium boards | 2 | 2 | 5 | 5 | 3 | 2 | 2 | 21 |
| Family guardian reports | 2 | 1 | 4 | 4 | 4 | 3 | 3 | 21 |
| Residence status renewal | 3 | 2 | 3 | 2 | 4 | 4 | 3 | 21 |
| Licence expiry | 2 | 2 | 2 | 2 | 5 | 5 | 3 | 21 |
| Parent's hospital or facility admission | 2 | 2 | 2 | 1 | 3 | 5 | 3 | 18 |

Ticket deadlines score highest in total but fail the gate: one comparison lists seven apps,
several of them free. Easy-to-build deadline trackers are already crowded, so ease of building works against a gap.

## Food allergy home intake

- **Problem:** after a challenge test, families repeat a set amount at home. One parent
  weighed grams, raised by 1 g after three clear doses, and stepped back after hives.
- **Size:** 526,705 students had a food allergy in FY2022, and 187,490 had filed the school
  care form. How many follow a home intake plan is unknown.
- **Competition:** no established Japanese app found that tracks doses in grams against a plan.
  Allergie Challenge is a demo, and すまいるノート dates from 2021 with unconfirmed status.
  Alice Care does it overseas ($9.99 and $99.99), without Japanese listed.
- **Action beyond logging:** show today's amount from the doctor's plan, time the observation
  period, stop and point to the doctor's instructions after a reaction, sync caregivers, prepare the visit report.
- **Main risk:** safety. The Japanese guideline does not recommend oral immunotherapy as general
  practice and warns against casual increases at home. The app must follow amounts set by a
  doctor and never propose an increase, which also could make it a medical device.
- **App Store:** guideline 5.1.1(ix) says healthcare apps should come from a legal entity, not an
  individual. Limiting the app to records avoids most of this but removes the action that set it apart.

## Family guardian reports: do not build

- **Need:** real. Family guardians interviewed by the government called the yearly report a heavy burden.
- **Tools already there:** the courts give out an Excel set with formulas. 後見アシスト reads passbook
  photos, drafts the report and outputs Excel, free during its preview. SMBC launched receipts, bank
  sync and court reports at ¥990/mo in 2022 (current availability not confirmed). かんたん後見 costs ¥11,000/yr.
- **Size:** the number of relatives now serving is not published. Applying the 2025 and 2019 appointment
  shares (16.4% and 21.8%) to 259,901 users gives about 43,000 to 57,000. At ¥990 a month, ¥500,000 a
  month takes about 505 users, roughly 1% of them, and municipalities themselves struggle to contact them.
- **Reform:** existing guardianships stay under the old rules. New cases, on a date no later than December
  2028, become assistance that ends when the need ends. A yearly report on the person's condition
  remains, along with whatever the court orders. Forms may change, and online filing opens by June 2028.
- **Paying:** reasonable costs can come from the ward's property. Whether software qualifies was not found.
- **Law:** a tool that formats the user's own input looks defensible, but the ministry's 2018 answer covered
  company registration, not court documents. Individual advice would cross the line. Bank data
  adds leak reporting duties, and the App Store asks for a legal entity when sensitive information is required.

## Disabled child paperwork

- **Problem:** certificates, handbooks and allowances renew on different cycles and need medical
  certificates booked months ahead. A late allowance renewal costs ¥38,930 to ¥58,450 a month.
- **Size:** 627,300 monthly users of the two main child services (some may use both). At
  ¥5,760 a year, 1% is about ¥36M.
- **Competition:** apps cover records and community; none found plans all renewals together.
  ミライロID added handbook renewal links in December 2026, starting with Yokohama.
- **Main risk:** municipalities already mail notices, rules vary by municipality, and no one was
  found paying for this. ミライロID could extend to other certificates.

## Adult children supporting ageing parents

6.288 million people cared for family in 2022, but the three ideas checked for them are weak.

- **Hospital visits:** fails the gate. かぞくののーと (¥300/mo for five people) already records who
  accompanies the parent and what to bring. At least three free or cheap apps log visits, and ケアノテ
  launched in November 2026. Few have visible ratings, so supply has grown before proven demand.
- **Contracts:** Keepy lists contracts and gives family a cancellation checklist (free, or ¥3,480
  once). No product found follows a parent's cancellations to completion. Identity checks often
  require the parent, and the work is mostly done once.
- **Admission:** fails the gate. Packing lists and move-in checklists are free, partly because
  facility referral pays for them, and the need lasts weeks.

## Wedding preparation: do not build

Checked separately and not scored. About 218,000 couples a year hold a reception (505,656 marriages × 43.1%),
but each uses such an app once. Checklists, invitations, replies and some seating charts are already free, funded
by advertising or gift payment fees, and after-party organisers have イベサポ.

## Year-end parties and reunions: do not build

Checked separately and not scored. Each step has a free or cheap tool: 調整さん and LINE's scheduling agent for dates,
のみらく for restaurants, 幹事Pay for collecting and chasing fees, and a ¥800 kit for reunion rosters. LINE already holds the
group chat, so an added app has to pull participants out of it. Handling the money may require registration.

## Household finance: do not build

Checked separately and not scored. The complaint is real: ドコモSMTBネット銀行 stopped API connections from 2026-12-15 to about
2027-01-31. But the bank stopped them, so Moneytree has the same outage and a new app would too.

- Fetching account data needs registration and a contract with each bank.
- Reading screenshots, CSV files or notification emails avoids fetching from the bank, but free tools already do it and the
  user takes on the work that automatic connections remove. Whether every such design falls outside registration was not confirmed.
- Money Forward ME and Moneytree already connect to AI assistants.

## What to check next

- Start from a problem observed in a real household, then check competition. Searching by market
  found existing products each time a niche was examined closely.
- Disabled child paperwork has not had the same deep check as guardian reports, so its gap may also shrink.
- Willingness to pay. The evidence here is prices of similar products, not sales.

## Limits

- Competitors came from web search and store pages, so small or new apps may be missing.
- Intractable disease payment caps were dropped because the government is working on digital cap management.

## Related

- [Quick Side Income for a Developer in Japan](./quick-side-income-japan.md) — faster income than any app idea
- [Paid Apps People Complain About in Japan](./paid-app-complaints-japan.md) — a second search that starts from paying, dissatisfied users
- [Open App Search Across Genres](./open-app-search.md) — later search without a fixed genre
