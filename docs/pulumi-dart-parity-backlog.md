# Pulumi Dart Parity Backlog (harden-fixme-parity-and-coverage)

Last updated: 2026-12-24

## Inventory Method

Command:

```bash
rg -n "TODO|FIXME|UnimplementedError" pulumi-language-dart packages/pulumi-dart \
  -g '!**/testdata/published/**'
```

Current result (2026-12-24): no `TODO`/`FIXME` matches, and two
`UnimplementedError` matches, both intentional and classified:

- `pulumi-language-dart/codegen/program_not_implemented.go` — generator
  emission for the PCL `notImplemented()` builtin, not a placeholder.
- `packages/pulumi-dart/lib/src/deployment/deployment.dart` (`Deployment.requirePulumiVersion`) —
  abstract-base default that throws; `DeploymentImpl` overrides it. Kept as the
  documented base-class contract.

Generated snapshots under `testdata/published` are excluded from the scan.

This document captures the markers that were resolved in this change slice, their classification, and upstream behavior references used for parity decisions.

## Resolved Backlog Items

| Marker location (pre-fix) | Class | Resolution | Upstream reference note |
| --- | --- | --- | --- |
| `pulumi-language-dart/main.go` (`Handshake` missing engine address) | host | return structured `InvalidArgument` gRPC status instead of generic error | `pulumi/sdk/nodejs/cmd/pulumi-language-nodejs/main.go`, `pulumi/sdk/python/cmd/pulumi-language-python/main.go`, `pulumi/sdk/go/pulumi-language-go/main.go` |
| `pulumi-language-dart/main.go` (`GetRequiredPackages` missing program info / dirs) | host | fail-fast with deterministic `InvalidArgument` errors | same host parity references as above |
| `pulumi-language-dart/main.go` (`DeterminePossiblePulumiPackages` TODO) | host | deterministic pubspec discovery from request pwd fallback, no placeholder path | `pulumi/sdk/*/cmd/pulumi-language-*/main.go` package discovery behavior |
| `pulumi-language-dart/main.go` (`GenerateProgram` nil request) | host/generator | explicit request validation + deterministic diagnostics | `pulumi/sdk/nodejs/cmd/pulumi-language-nodejs/main.go` and peers generation RPC contracts |
| `pulumi-language-dart/main.go` (`GenerateProject` missing target dir) | host/generator | explicit `InvalidArgument` for missing target directory | same generation RPC parity references |
| `pulumi-language-dart/main.go` (`GeneratePackage` missing directory/schema + extra-file collisions) | host/generator | deterministic request validation and collision rejection | same generation RPC parity references |
| `pulumi-language-dart/main.go` (`Pack` missing/invalid package directory) | host/generator | deterministic argument validation for file/missing paths | same generation RPC parity references |
| `pulumi-language-dart/codegen/codegen_artifacts.go` / `codegen_package_artifacts.go` generated TODO comments (`generatedProgramStub`, `generatedPackageExampleMain`; formerly in `main.go`) | generator | removed TODO placeholder wording from shipped generated entrypoints | `pulumi/sdk/nodejs/cmd/pulumi-language-nodejs/testdata/...` generated scaffolds do not ship TODO placeholders for runtime-critical flows |
| `packages/pulumi-dart/lib/src/deployment/{call,invoke,deployment}.dart` package registration error swallowing | runtime | surface `registerPackage` failure deterministically and stop monitor RPC requiring `packageRef` | `pulumi/sdk/go/pulumi/context.go` invoke/call/register resource packageRef flows |
| `packages/pulumi-dart/lib/src/deployment/deployment.dart` unchecked `ignoreChanges` path handling | runtime | validate invalid paths before RPC and preserve deterministic ordering | `pulumi/sdk/go/pulumi/context.go` request construction with `ignoreChanges` |
| `packages/pulumi-dart/test/mocks/mock_monitor.dart` (`FIXME`/`UnimplementedError`) | test-only | replaced placeholders with concrete struct conversion and deterministic harness behavior | N/A (test harness-only parity support) |
| `packages/pulumi-dart/test/core/*` (`UnimplementedError` in monitor fakes) | test-only | replaced with explicit `GrpcError.unimplemented`/`StateError` to avoid masked behavior | N/A (test harness-only parity support) |

## Obsolete/Deferred Classification Notes

No production TODO/FIXME markers are deferred. The two `UnimplementedError`
hits in the current inventory are intentional (see Inventory Method) and are
not placeholders.

Obsolete placeholders removed outright:

- `packages/pulumi-dart/lib/src/deployment/runner.dart`
  - Rationale: duplicate/dead runner path with placeholder behavior; canonical runtime entrypoint is `Deployment.run` in `packages/pulumi-dart/lib/src/deployment/deployment.dart`.
- `packages/pulumi-dart/lib/src/deployment/engine_logger.dart`
  - Rationale: duplicate/dead logger implementation with placeholder `print` methods; canonical logger is `packages/pulumi-dart/lib/src/engine_logger.dart`.
- `packages/pulumi-dart/lib/src/pulumi_dart_base.dart`
  - Rationale: template stub file not part of runtime surface.

## Coverage + Mutation Follow-up Priorities

Latest local baseline, refreshed 2026-12-24 via `task test:coverage` and
`task test:mutation:dry:coverage` (artifacts are gitignored, so these numbers
live only in this document):

- line coverage: `89.02%` filtered (`packages/pulumi-dart/coverage/lcov.filtered.info`,
  excludes generated `lib/src/pulumirpc/`; this is the figure the
  `test:coverage:ratchet` task compares against its 29.27% floor in
  `Taskfile.yml`); `58.17%` unfiltered
- mutation dry run with coverage: 1299 mutants, 48 not covered

Highest-volume mutation hotspots for follow-up slices:

1. `lib/src/deployment/deployment.dart` (369)
2. `lib/src/resource/resource.dart` (164)
3. `lib/src/callback_server.dart` (159)
4. `lib/src/serializer.dart` (142)
5. `lib/src/deserializer.dart` (109)

These are the priority targets for additional assertions and failure-path test expansion.
