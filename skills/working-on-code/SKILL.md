---
name: working-on-code
description: >
  Rules for writing, changing, refactoring, or reviewing code. Use before any code edit or code review.
---

# Working on code

- Simple systems, obvious software, the smallest mental model. Minimal working solution. YAGNI.
- Do the request, not more: no extra fallbacks, helpers, tests, docs, cleanup, compatibility, memory, or notes.
- Before finishing, check each design point the user settled against the diff.
- Read and follow strictly the `clean-code-style` skill when writing, refactoring or reviewing code.
- For single one-off html reports or files or sites use TailwindCSS v4 (jsdelivr CDN for v4+).
- TanStack Start routes are file-based: `src/routes/foo/bar/qux.tsx`.
- Review the worktree including uncommitted changes, not only `HEAD`.
- Working with Effect.ts: always v4, it is on npm `latest` dist-tag already.
- Rapid prototypes: no old-behavior compatibility unless asked.
- Put generic reusable helpers in `utils.ts` (or similar for the project) and export them. Before adding a local helper, check the central utilities and existing exports so the same logic is not implemented twice.
- Do not preserve superseded APIs or add regression tests for them during refactors.
- When Solidity: always use reverts and errors, not requires. NEVER USE REQUIRE ANYWHERE, EVEN IN DOCS OR GUIDES.
