# Contributing To Pulumi Dart

This guide is for contributors working on the language host, core SDK, and provider generation workflow.

## Prerequisites

- Go
- Dart SDK
- Pulumi CLI
- GitHub CLI (`gh`), authenticated for `repodoc upstream:check`
- `jq`
- `curl`
- `task` (Taskfile runner)

To use the same devenv CLI as CI with Nix flakes enabled, run the following
from the repository root.

```bash
rev=$(jq -er '.nodes.devenv.locked.rev' devenv.lock)
nix run "github:cachix/devenv/$rev#devenv" -- shell -- integration-check
```

To refresh the environment, update the devenv release tag in `devenv.yaml`,
run `devenv update`, and repeat the check above. Commit the configuration
and lockfile together. Dart, Go, and Pulumi have separate pins in `devenv.nix`.

Initialize submodules:

```bash
git submodule update --init --recursive
```

## Helper Files

Use these as the source of truth for contributor workflows:

- `Taskfile.yml`: primary command entrypoint for setup, generation, smoke tests, and checks
- `packages/README.md`: generated provider package workflow and conventions
- `packages/sdks/schema_sources.json`: provider schema sources and local mapping
- `repodoc schema:check`: upstream schema drift detection
- `repodoc upstream:check`: upstream runtime, SDK, codegen, and overlay review
- `scripts/install-pulumi-language-dart.sh`: install script for language host releases
- `website/README.md`: docs site development commands

## Common Workflows

### Core SDK and Host Validation

```bash
cd packages/pulumi-dart
dart pub get
dart analyze
dart test

cd ../../pulumi-language-dart
go test -count=1 ./...
```

The wire compatibility tests use the Pulumi Go SDK pinned in
`pulumi-language-dart/go.mod`. They generate fresh protobufs in both
languages and check resource references, assets, secrets and partially known
collections. A Go → Dart → Go round trip also checks nested archive contents,
exact non-UTF-8 bytes, output metadata and dependency URNs.

Run these checks from the repository root without starting a deployment.
Use `-count=1` so Go picks up changes to Dart sources.

```bash
(cd packages/pulumi-dart && dart pub get)
(cd pulumi-language-dart && go test -count=1 -v ./wirecompat)
```

### Generate Language Conformance Testdata

The canonical conformance test definitions come from the pinned Pulumi
submodule under `thirdparty/pulumi`. The Dart language test runs those
definitions and checks the generated Dart SDKs and programs against snapshots
in `pulumi-language-dart/testdata/published`.

Fetch the upstream version you want to test against first. To get the pin
already committed in this repo:

```bash
git submodule update --init --depth 1 thirdparty/pulumi
```

To move the pin to a newer upstream tag:

```bash
make pin-pulumi-submodule PULUMI_VERSION=vX.Y.Z
```

Commit the updated `thirdparty/pulumi` gitlink (and any other version pins —
see `docs/upstream-maintenance.md`). No `repodoc` command fetches or classifies
conformance tests.

Conformance drift is enforced by `TestLanguageConformance` itself
(`pulumi-language-dart/language_test.go`), not by `repodoc`: every upstream
test name must appear in exactly one of `passingConformanceTests` (must pass)
or `unsupportedConformanceTests` (explicit skip with a reason). The test fails
when upstream adds an unclassified test, removes a classified one, or a name
lands in both lists. After updating the submodule, classify new/removed tests
there before regenerating snapshots — the classification check runs before any
test executes, including under `PULUMI_ACCEPT=true`.

Regenerate the snapshot for one conformance case first:

```bash
devenv shell -- bash -c '
  cd pulumi-language-dart
  PULUMI_ACCEPT=true go test -count=1 -v -timeout=10m \
    -run "^TestLanguageConformance$/^l2-raw-string-bytes$" .
'
```

Replace `l2-raw-string-bytes` with the exact upstream conformance test name.
Review the resulting changes under `pulumi-language-dart/testdata/published`
before accepting them.

After validating an individual case, regenerate snapshots for every supported
case:

```bash
PULUMI_ACCEPT=true devenv shell -- language-conformance-test
```

Run the suite normally afterward to prove the committed snapshots are stable:

```bash
devenv shell -- language-conformance-test
```

Do not edit generated files under `testdata/published` by hand. Provider and
policy fixtures under `pulumi-language-dart/testdata/providers` and
`pulumi-language-dart/testdata/policies` are maintained inputs, not generated
snapshots.

### Check Protobuf Drift

Dart protobuf stubs in `packages/pulumi-dart/lib/src/pulumirpc` are generated
from `thirdparty/pulumi/proto` (requires `protoc` and the Dart `protoc_plugin`;
`make install` activates the plugin). There is no `repodoc` command for this —
regenerate and diff, which is exactly what the Dart CI `proto-regeneration`
job does:

```bash
make generate
git diff --exit-code -- packages/pulumi-dart/lib/src/pulumirpc
```

A non-empty diff means the committed stubs are stale for the pinned submodule:
review and commit the regenerated stubs, then fix any resulting compile errors.
See `docs/upstream-maintenance.md` for the full upstream-version update
workflow, including the other version pins that must move with the submodule.

### Generate A Provider SDK

```bash
task setup
task generate:provider PACKAGE=gcp
```

Generated output goes to `packages/sdks/<provider>`.

### Smoke Test A Generated Provider

```bash
task smoke:init PACKAGE=gcp
task smoke:preview PACKAGE=gcp
```

### Check Schema Drift

```bash
repodoc schema:check
repodoc schema:check --provider aws
repodoc schema:check --fail-on-drift

# Machine-readable output for automation
repodoc schema:check --provider aws --json --pretty
```

### Audit Upstream SDK Work

```bash
repodoc upstream:check --core-only
repodoc upstream:check --provider aws
repodoc upstream:check --details
```

See `docs/upstream-maintenance.md` for review boundaries and the current parity
backlog.

## Pull Request Checklist

- Keep commits atomic and scoped.
- Run tests/checks for the subsystem you changed.
- If generator output changes, regenerate affected provider packages.
- Update docs when behavior or contributor workflow changes.

## CI And Release Workflows

- `.github/workflows/dart-ci.yml`
- `.github/workflows/dart-schema-drift.yml`
- `.github/workflows/dart-release-language-host.yml`

Language host release artifacts are produced from version tags (`vX.Y.Z`).
