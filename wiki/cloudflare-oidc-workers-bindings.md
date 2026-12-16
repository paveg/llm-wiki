---
title: Cloudflare OIDC Workers Bindings
updated: 2026-12-16
tags: [cloudflare, workers, oidc, workload-identity, security]
sources: [../sources/cloudflare-oidc-workers-bindings.md]
---

# Cloudflare OIDC Workers Bindings

Two Workers bindings (open beta, announced 2026-12-16) that give a Worker a
Cloudflare-issued OIDC identity, so it can call AWS, Google Cloud, Anthropic,
OpenAI, or any OIDC-trusting API **without storing long-lived API keys as
secrets**.

## What it replaces

Before: a static API key or cloud access key in Workers secrets. Plain OIDC
workload identity (as in GitHub Actions) removes the static key but still puts
the OIDC JWT and the exchanged short-lived credential in application memory,
where logs, SSRF/redirects, or a compromised dependency can leak them. These
bindings keep both out of the Worker's code.

## The two bindings

| Binding | API | Worker sees a token? | Use for |
| --- | --- | --- | --- |
| `federated_credentials` | scoped `fetch()` that adds auth | No | AWS (SigV4), Google Cloud, Anthropic, OpenAI |
| `oidc_tokens` | `getToken()` returns a fresh JWT | Yes | Custom providers, internal APIs, Microsoft Entra ID |

- `federated_credentials` validates the destination, strips caller-supplied
  credentials, and blocks redirects.
- Put `oidc_tokens` in a separate gateway Worker reached by a Service binding,
  so the raw JWT stays out of application code.
- The two use **different issuers**, so a provider's trust policy can accept only
  the `federated_credentials` one and reject raw-token use:
  - `https://oidc.cloudflare.com/accounts/<ACCOUNT_ID>/federated`
  - `https://oidc.cloudflare.com/accounts/<ACCOUNT_ID>`

## Usage sketch (TypeScript)

```ts
// cloudflare.config.ts
env: {
  ORDERS_AWS: bindings.federatedCredential({
    provider: "aws",
    roleArn: "arn:aws:iam::123456789012:role/orders-worker",
    region: "eu-west-1",
  }),
}

// Worker
const res = await env.ORDERS_AWS.fetch(
  "https://orders-bucket.s3.eu-west-1.amazonaws.com/latest.json",
);
```

For SDKs, pass the binding's `fetch` and a placeholder key: the Anthropic SDK
example uses `apiKey: "oidc-managed"` with
`fetch: (url, init) => env.ANTHROPIC.fetch(url, init)`; the binding strips the
placeholder.

## Identity and trust

- `sub` is `worker:<WORKER_ID>`; previews get `worker:<WORKER_ID>:preview:<PREVIEW_ID>`
  and local dev `worker:<WORKER_ID>:dev`, so prod-only roles can exclude them.
  Previews do not inherit production bindings.
- JWTs live five minutes, signed ES256 (default) or RS256 (needed for Entra ID).
  Post-quantum (ML-DSA) signing is planned once providers can verify it.
- AWS setup: register the `/federated` issuer as an IAM OIDC provider; the role
  trust policy allows `sts:AssumeRoleWithWebIdentity` with `StringEquals` on
  `aud` and `sub`.

## Open points

Pricing, plan availability, and rate limits are not stated in the announcement.
This page was written from fetch-tool summaries of the post, not its full text.

## Related

- None in this wiki yet.
