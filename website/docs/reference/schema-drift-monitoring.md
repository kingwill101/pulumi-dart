---
sidebar_position: 4
---

# Schema Drift Monitoring

This project monitors upstream Pulumi provider schemas for drift against the schema snapshots currently tracked in this repository.

## What is checked

For each provider in `packages/sdks/schema_sources.json`:

- local schema version in `packages/sdks/schemas/<provider>.schema.json`
- upstream schema version from Pulumi Registry
- canonical JSON SHA-256 checksum of local vs upstream schema
- generated package version parity (`packages/sdks/<provider>/pubspec.yaml` vs local schema version)

## Drift definition

A provider is considered drifted when either of these is true:

- upstream schema version changed
- upstream schema canonical checksum changed

Checksum drift catches cases where schema content changes without a version bump.

## Local usage

Check all providers:

```bash
dart run repodoc schema:check
```

Check one provider:

```bash
dart run repodoc schema:check --provider aws
```

Fail non-zero if any drift is detected:

```bash
dart run repodoc schema:check --fail-on-drift
```

## CI pipeline

Workflow:

- `.github/workflows/dart-schema-drift.yml`

Behavior:

- runs on schedule (daily), manual dispatch, and relevant pull requests
- runs one matrix job per provider from `packages/sdks/schema_sources.json`
- uploads per-provider JSON reports as workflow artifacts
- fails provider job when drift is detected

## Automated provider update pull requests

`.github/workflows/dart-provider-updates.yml` runs every Monday and can also be
started manually for one provider. It checks each provider independently and,
only when drift exists, refreshes the committed schema and generated Dart
package in a provider-specific pull request. Its stable
`automation/provider-<provider>` branches allow later runs to update an existing
PR instead of opening duplicates.

The workflow uses `PROVIDER_UPDATE_TOKEN` when that repository secret exists,
falling back to `GITHUB_TOKEN`. A fine-grained token or GitHub App token should
have repository contents and pull-request write access. Using a dedicated token
also ensures that opening or updating an automated PR triggers the normal
pull-request CI workflows; events created by `GITHUB_TOKEN` do not trigger new
workflow runs.

## Update workflow when drift is detected

Update one provider deliberately with `dart run repodoc`, then review both the schema and
generated Dart changes:

```bash
dart run repodoc packages:update --provider <provider>
dart run repodoc schema:check --provider <provider>
```

If the schema checksum changed without an upstream version bump, explicitly
allow that exceptional update:

```bash
dart run repodoc packages:update --provider <provider> --allow-same-version
```

Commit the updated schema under `packages/sdks/schemas/` together with the
regenerated package under `packages/sdks/<provider>/`.

## Runtime, SDK, and fixture drift

Provider schema checks do not cover changes to the Pulumi language runtime,
protocol, code generator, Automation API, or hand-written provider overlays.
Review those separately:

```bash
dart run repodoc upstream:check --core-only
dart run repodoc upstream:check --provider aws
dart run repodoc upstream:check --details
```

`repodoc upstream:check` only audits upstream release notes. It does not fetch
upstream code, classify conformance tests, or regenerate protobuf stubs.

Language conformance fixtures and protobuf definitions are generated from the
Pulumi version pinned in `thirdparty/pulumi`. Fetch that version
(`git submodule update --init --depth 1 thirdparty/pulumi` for the committed
pin, or `make pin-pulumi-submodule PULUMI_VERSION=vX.Y.Z` to move it), and
commit the updated gitlink together with the other version pins (`Makefile`,
Go modules, `devenv.nix`, workflows, `docs/ci-devenv.md`).

Conformance drift is enforced by `TestLanguageConformance` in
`pulumi-language-dart/language_test.go`, not by `repodoc`: every upstream test
must be classified in exactly one of `passingConformanceTests` or
`unsupportedConformanceTests`. Classify new/removed tests first, then
regenerate one affected upstream case:

```bash
devenv shell -- bash -c '
  cd pulumi-language-dart
  PULUMI_ACCEPT=true go test -count=1 -v -timeout=10m \
    -run "^TestLanguageConformance$/^<upstream-test-name>$" .
'
```

Then regenerate all supported snapshots and immediately run the suite without
accept mode:

```bash
PULUMI_ACCEPT=true devenv shell -- language-conformance-test
devenv shell -- language-conformance-test
```

Protobuf drift in `packages/pulumi-dart/lib/src/pulumirpc` is checked the same
way Dart CI checks it — regenerate and fail on any diff (no `repodoc` command
exists for this):

```bash
make generate
git diff --exit-code -- packages/pulumi-dart/lib/src/pulumirpc
```

See [Upstream maintenance](https://github.com/kingwill101/pulumi-dart/blob/master/docs/upstream-maintenance.md)
for the full pinned-version update workflow.

Review changes under `pulumi-language-dart/testdata/published`; never edit those
generated snapshots by hand. Files in
`pulumi-language-dart/testdata/providers` and
`pulumi-language-dart/testdata/policies` are maintained inputs and should only
change intentionally.

## Maintaining provider scope

To add/remove providers from drift monitoring, update:

- `packages/sdks/schema_sources.json`

## Next steps

- [Generate provider SDKs](../providers/generate-provider-sdk.md)
- [Dependency registry](../providers/dependency-registry.md)
- [Upstream maintenance](https://github.com/kingwill101/pulumi-dart/blob/master/docs/upstream-maintenance.md)

## Related links

- [Community contribution guidance](./community-support.md)
