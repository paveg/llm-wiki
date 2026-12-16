---
title: tsugi (Programming Language)
updated: 2026-12-16
tags: [programming-language, webassembly, wasmgc, language-design]
sources: [../sources/tsugi.md]
---

# tsugi (Programming Language)

A statically typed, garbage-collected language with unions and pattern
matching that compiles **only** to WebAssembly (WasmGC + WASI). Designed by
Dan Kogai and written with Claude Code; first commit 2026-12-05, release 0.1.0
on 2026-12-16. Self-hosting: the compiler is written in tsugi and must emit
byte-identical wasm to the TypeScript bootstrap compiler (stage0).

## Core design

- **One backend.** wasm + WASI only. Native speed is left to an AOT wasm
  runtime (wasmtime); no x86/arm codegen, no LLVM.
- **Memory = WasmGC.** No allocator, collector or shadow stack in the runtime;
  a tsugi value is a WasmGC value. Requires a WasmGC-capable runtime.
- **Value semantics.** Arrays, maps, sets and structs are copy-on-write values
  (Swift model). Sharing is explicit through a link `T^`.
- **Generics by monomorphization**, traits resolved at compile time only (no
  trait objects yet). Polymorphic recursion is rejected.
- **Errors.** No exceptions. Bugs (overflow, out-of-range index) trap with
  file and line and exit 70; expected failures return `Result`. `&+` wraps.
- **Numbers state their size** (`Int64`, `Float64`, `U8`...), never mix
  implicitly. `BigInt`, `Complex`, SIMD vectors (`VI32x4`) are built in.
- **Text is grapheme clusters** (Swift's `String` model), separate from
  `Bytes`; regexps match whole graphemes.
- **Modules are files**, optionally by URL, fetched once and pinned by
  `tsugi.lock`. No registry, no manifest. `export` is the only access control.
- **No C FFI.** Outside world via WASI, or with `--js`, typed imports of
  JavaScript module functions (`use { now():Float64 } from './clock.js'`).
- **Compiled `eval`.** `World().eval(src)` type-checks and interprets tsugi at
  run time, returning errors as values (adds ~1 MB to the binary).
- `async`/`await` with `Promise<T>`; no threads or shared-memory concurrency.

Syntax borrows by name: Swift (`let`/`var`, `T?`, `if let`, `$0`, trailing
closures, `&+`), OCaml (unions, exhaustive `match`, inference), Rust (`trait`,
`Result`), JavaScript (`push`, `${}`, `42n`, `/re/`, insertion-ordered maps).
Functions are declared with `let` (no `fn`/`func`); methods as
`let Point.norm()`.

## Comparison

| Axis | tsugi | Go | Rust | TypeScript | MoonBit |
| --- | --- | --- | --- | --- | --- |
| Targets | WasmGC + WASI only (JS hosts via the same wasm) | native | native (LLVM), wasm | JS | WasmGC, wasm, JS, native/C, LLVM |
| Memory | WasmGC GC | GC | ownership/borrowing | JS GC | GC / RC per backend |
| Types | static, inferred locally; unions + `match` | static, structural interfaces, generics | static, ADTs, traits | gradual, structural, erased at run time | static, ADTs, traits |
| Collections | copy-on-write values | reference slices/maps | owned values | references | references (opt-in value types) |
| Errors | trap for bugs, `Result` for input | `error` values, panic | `Result`, panic | exceptions | `Result`/raise |
| Concurrency | async/await, single-threaded | goroutines + channels | threads, async | event loop | async runtime |
| FFI | none to C; typed JS imports | cgo | C FFI | JS/npm | C, JS |
| Packages | file/URL + lockfile | modules + proxy | crates.io | npm | mooncakes.io |
| Maturity | 0.1.0, 11 days old | stable since 2012 | stable since 2015 | stable | 1.0 compiler stable (2026-11) |

The tsugi column is from its repository and a local run; MoonBit's targets and
maturity are from its blog. Other cells for Go, Rust, TypeScript and MoonBit are
general knowledge, not re-checked for this page.

From a Go/TypeScript/Ruby angle:

- **vs Go.** Similar "one simple toolchain" spirit, but tsugi has sum types,
  exhaustive `match`, overflow traps and ordered maps where Go has
  `interface`, `if err != nil`, silent wraparound and randomized map order. Go
  wins on goroutines, native binaries, ecosystem and stability.
- **vs Rust.** Shares traits, `Result` and monomorphization, but swaps
  ownership/lifetimes for GC and copy-on-write values: Rust's type-level
  safety without the borrow checker, at the cost of control over memory and a
  performance floor set by the wasm runtime.
- **vs TypeScript.** Similar surface (`${}`, `42n`, JS method names) and runs in
  the same engines, but types are sound and enforced at run time (wasm), no
  implicit coercion, no `any`. Gives up npm and the DOM; JS interop is
  limited to typed calls of functions (no callbacks, objects or arrays yet).
- **vs Ruby.** Shares newline-terminated statements, trailing blocks
  (`xs.each { ... }`) and open types (`extend` any type), but is static and
  compiled.
- **vs MoonBit.** The closest relative: both are GC'd, ADT + trait languages
  aimed at WasmGC. MoonBit is a funded, multi-backend (wasm, JS, C/native,
  LLVM) production effort with a package registry, IDE and AI tooling. tsugi
  deliberately keeps one backend, value semantics and URL modules, and is a
  personal, experimental language.

## What it is for

Not a production language yet. Its niche, from its own design notes:

- **Portable CLI tools and filters** running anywhere wasmtime does
  (input as whole files/stdin, `Result`-based I/O, sysexits-style exit codes).
- **The same module in a browser / Deno / Node / Bun** without a separate
  backend, with JS BigInt/Promise/fetch when built `--js`.
- **Compilers, interpreters and DSLs**: deterministic map order, exact float
  text, Unicode-correct `Text`, and runtime `eval` with type checking (the
  compiler is its own first large program).
- **Language-design study**: each decision is written up in `design.md`, and
  `Dialogue.md` records how an LLM-assisted language was built request by
  request.

Weak fits today: multithreaded servers, systems/embedded code, anything
needing C libraries or a package ecosystem.

## Related

- None in this wiki yet.
