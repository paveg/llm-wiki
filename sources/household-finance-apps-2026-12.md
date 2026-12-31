# Source: household finance apps and bank connections (Japan, December 2026)

Read on 2026-12-31 through a fetch tool that returned summaries and excerpts, not full
pages. Some were stored copies.

## Outages

- ドコモSMTBネット銀行 (formerly 住信SBIネット銀行) stopped API connections from 2026-12-15 17:00 to about 2027-01-31 23:59, as a preventive
  security check, not after unauthorized access. Money Forward ME: https://support.me.moneyforward.com/hc/ja/articles/65418183104281
- Moneytree has the same outage to the same date (https://help.getmoneytree.com/ja/articles/19121155).
- Money Forward ME listed 27 entries with connection problems on 2026-12-28 (https://support.me.moneyforward.com/hc/ja/articles/900003514266)
  and 51 services with no expected return (https://support.me.moneyforward.com/hc/ja/articles/12324650086809).
- In May 2026 Money Forward suspended bank connections after unauthorized access to its GitHub account. About 10 days later there was
  no restart date, and some users asked for refunds or cancelled (https://www.itmedia.co.jp/news/articles/2605/11/news056.html).
  Restoration began on 2026-05-12 (https://www.itmedia.co.jp/news/articles/2605/12/news075.html, search result title only).

## Rules and access

- A service that fetches bank account information for users needs registration as an electronic payment agent
  (電子決済等代行業): non-negative net assets, no recent violations, adequate systems (https://it-bengosi.com/blog/kakeibo/).
- It must also sign a contract with each bank. Using the customer's banking ID and password is not exempt
  (https://thefinance.jp/law/180517, 2018).
- Moneytree's LINK API Private is for companies only; no price shown (https://getmoneytree.com/jp/link/link-api-private).

## Apps and AI connections

- Money Forward ME: ChatGPT app since 2026-09-17 (https://corp.moneyforward.com/news/release/service/20260917-mf-press-3/, search result
  title only), Meta Muse since 2026-10-24, read only (https://support.me.moneyforward.com/hc/ja/articles/63466971525785).
- Moneytree MCP: Claude since 2026-10-29, on free and paid plans (https://prtimes.com/main/html/rd/p/000000157.000007202.html).
- Claude personal finance beta: bank and card connection, US only (https://claude.com/ja/changelog/personal-finance-beta, 2026-11-05).
- Without bank connections: C/LIP reads card statement screenshots and some CSV files, free beta
  (https://zenn.dev/snrnapa/articles/3103138faf7a50); Floww reads card notification emails, free plan (https://floww-app.dev/).
