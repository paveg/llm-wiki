# Source: tsugi programming language

Origin: https://github.com/dankogai/tsugi (commit 28db698, 2026-12-16; release 0.1.0)
Also: https://www.moonbitlang.com/blog/ and
https://www.moonbitlang.com/updates/2026/07/13/moonbit-0-10-4-release (MoonBit status, for comparison)

Read on 2026-12-16: README.md, documents/design.md, documents/features.md,
documents/Promise.md, documents/Vector.md, TODO.md, CHANGELOG.md, Dialogue.md
(opening), slides/pet-peeves.md, benchmark/README.md, repository layout.

## README (excerpt)

"The tsugi programming language: statically typed, garbage-collected, with
unions and pattern matching, compiled to WebAssembly."

Design bullets in README:
- One backend: wasm + WASI. Native code comes from running the wasm through an
  AOT runtime, not hand-written arm64/amd64 backends.
- WasmGC for memory. No collector or shadow stack in the runtime.
- Generics by monomorphization. No value is boxed; polymorphic recursion is rejected.
- Values, copied on write (as in Swift). Shared state is held through a link, `T^`.
- Closures copy a `let` and share a `var`.
- No C FFI. The outside world is reached through WASI and host imports.
- Self-hosting early. The compiler is written in tsugi and builds itself; the
  bootstrap compiler (stage0, TypeScript on Deno) must emit the same module.

Usage: compiler is a WASI program at `bootstrap/tsugi.wasm`; needs wasmtime 47+.
`bin/tsugi run|build|check|fetch`. `--js` builds for Deno/Node/Bun/browser, which
adds the engine's BigInt, Promise/fetch, and typed calls into JS modules
(`use { now():Float64 } from './clock.js'`).

## Facts noted from documents and slides

- Origin: designed by Dan Kogai, written with Claude Code ("Dan asks and decides;
  Claude builds"). First commit 2026-12-05; 0.1.0 on 2026-12-16. Slides: 11 days,
  232 commits, 1,085 golden tests; stage0 ~20k lines TS, compiler ~25k lines tsugi.
- Influences named in slides: Swift (`let`/`var`, `T?`, `if let`, `$0`, trailing
  closure, `&+`, `Character`), OCaml (unions, exhaustive `match`, inference),
  Rust (`trait`, `Result`, monomorphized generics), JavaScript (`push`, `${}`,
  `42n`, `/regexp/`, insertion-ordered maps), Perl (PCRE-style regexps).
- No exceptions: bugs (overflow, out-of-range index) trap with file and line and
  exit status 70; expected failures are `Result` (e.g. `readFile`). `&+` wraps.
- No `Int`/`Float`: `Int64`/`Float64`/`Float32` and sized ints; no implicit mixing.
- `Text` = grapheme clusters (Swift's model), `Bytes` separate; regexps match whole graphemes.
- Traits resolved at compile time only; no trait objects yet (TODO). Nothing derived for structs/unions.
- Modules are files; may be URLs, fetched once into `.tsugi/` and pinned by
  `tsugi.lock` (no registry). Only `export` for access control.
- `World().eval(src)`: runtime eval with full type checking, interpreted;
  adds about 1 MB to programs that use it.
- async/await with `Promise<T>` (single-threaded; no threads or shared-memory
  concurrency mentioned in documents). SIMD vector types `VI32x4` etc.
- TODO: full exhaustiveness checking, deriving, trait values, directory listing,
  JS callbacks, more of fetch without a JS engine.

## Local run (2026-12-16, wasmtime 50.0.0)

- `bin/tsugi --version` → `tsugi 0.1.0 (28db698)`.
- FizzBuzz builds in ~2 s, wasm 16 KB, runs in ~0.02 s.
- Same program plus `World().eval` → 1.9 MB wasm.
- `"👍🏽".count` → 1; `I64::max.plusChecked(1)` → `err(overflow)`;
  `say(I64::max + 1)` → `b.tsugi line 1: integer overflow`, exit 70.
- `w.eval("double(1.5)")` → `err(1:8: argument 1 of \`double\` must be Int64, found Float64)`.

## MoonBit status (for comparison)

- MoonBit blog lists "The MoonBit 1.0 Compiler Is Stable" (2026-11-26).
- 0.10.4 (2026-07-13): native backend (x86-64 Linux, macOS Apple Silicon debug
  default), C backend for release builds, Wasm, `moonbitlang/async`.
- Earlier: JS backend (2024-04), LLVM backend (2025-03), ESP32-C3 native (2025-04).
- Package registry: mooncakes.io.
