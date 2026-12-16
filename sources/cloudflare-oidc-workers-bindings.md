# Source: Cloudflare blog — OIDC Workers bindings

Origin: https://blog.cloudflare.com/oidc-workers-bindings/ (published 2026-12-16;
authors Eric Falcão, André Cruz, Brendan Irvine-Broque)

Read on 2026-12-16 through a fetch tool that returned summaries and quoted
excerpts, not the full article text (the host was not reachable directly).
Everything below is from those fetch results.

## Summary returned by the fetch

- Problem: OIDC workload identity still leaves an OIDC token and a short-lived
  provider credential in the application's memory, where they can leak through
  logs, SSRF/redirects, or compromised packages.
- Two new Workers bindings, in open beta:
  - `federated_credentials`: a scoped `fetch()` that adds auth for AWS, Google
    Cloud, Anthropic and OpenAI. The Worker never sees the token or credential.
  - `oidc_tokens`: `getToken()` for custom providers and internal APIs. The post
    recommends isolating it in a separate gateway Worker reached by a Service
    binding, because `getToken()` exposes a raw JWT.
- The two bindings use separate OIDC issuers, so a cloud trust policy can allow
  only `federated_credentials` and block raw token use. The binding validates
  destinations, strips caller credentials, and blocks redirects.
- Preview deployments don't inherit production bindings and get distinct `sub`
  claims. Local development with remote bindings is mentioned.
- Signing: ES256 (default) or RS256. Post-quantum signing is planned; major
  providers don't yet verify ML-DSA OIDC tokens.
- Quotes: "zero static keys"; you "no longer have to store long-lived API keys
  as secrets."

## Config excerpt (cloudflare.config.ts)

```ts
env: {
  ORDERS_AWS: bindings.federatedCredential({
    provider: "aws",
    roleArn: "arn:aws:iam::123456789012:role/orders-worker",
    region: "eu-west-1",
  }),
  AZURE_OIDC: bindings.oidcToken({
    audience: "api://AzureADTokenExchange",
    alg: "RS256",
  }),
}
```

- `oidc_tokens` "defaults to `ES256`"; RS256 needed for Microsoft Entra ID.
- Previews in `wrangler.jsonc`: `previews.federated_credentials` /
  `previews.oidc_tokens`. Local dev: `dev: { remote: true }` or `remote: true`.

## Code excerpts (described)

- AWS: `env.ORDERS_AWS.fetch("https://orders-bucket.s3.eu-west-1.amazonaws.com/latest.json")`;
  the binding signs with SigV4.
- Anthropic SDK: `apiKey: "oidc-managed"` and
  `fetch: (url, init) => env.ANTHROPIC.fetch(url, init)`; the binding strips the
  placeholder. OpenAI: same pattern, no example. Google Cloud: supported, no example.
- `env.AZURE_OIDC.getToken()` returns a fresh JWT.

## Token claims and issuers

- `federated_credentials` issuer: `https://oidc.cloudflare.com/accounts/<ACCOUNT_ID>/federated`
- `oidc_tokens` issuer: `https://oidc.cloudflare.com/accounts/<ACCOUNT_ID>`
- `sub`: `worker:<WORKER_ID>`; preview `worker:<WORKER_ID>:preview:<PREVIEW_ID>`
  (with `execution: "preview"`); local dev `worker:<WORKER_ID>:dev`.
- Example JWT: `aud: "sts.amazonaws.com"`, AWS role claim, role session name,
  `session_duration: 900`, `iat`, `exp`, `jti`.
- Cloudflare "signs a fresh five-minute OIDC JWT" on a cache miss (`exp` = `iat` + 300).

## Provider-side setup

- AWS: register the `/federated` issuer as an IAM OIDC identity provider; role
  trust policy with `sts:AssumeRoleWithWebIdentity`, `sts:RoleAuthorizedByIdp`,
  and `StringEquals` on `aud` and `sub`.
- Microsoft Entra ID: register the `oidc_tokens` issuer and subject as a
  federated identity credential on the app registration.
- Google Cloud, Anthropic, OpenAI: the post points to step-by-step docs guides.

## Not stated in the post

Pricing, plan availability, rate limits.
