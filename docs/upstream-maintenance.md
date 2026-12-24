# Upstream maintenance

Provider schema regeneration does not cover changes to the Pulumi language
SDKs, language runtime protocol, Automation API, or hand-written provider
overlays. Review those separately with:

```bash
repodoc upstream:check --core-only
repodoc upstream:check --provider aws
repodoc upstream:check --details
repodoc upstream:check --json
```

The review ledger is `repodoc/upstream_review.json`. Its versions mean “reviewed
through,” not “currently installed.” Advance a boundary only after its findings
have been classified and any required Dart work has been completed or recorded.

`repodoc upstream:check` only audits upstream release notes. It does not fetch
code, classify conformance tests, or regenerate protobuf stubs — those are the
separate steps below.

## Updating the pinned Pulumi version

Conformance definitions (`pkg/testing/pulumi-test-language/...`) and protobuf
definitions (`proto/pulumi/*.proto`) both come from the `thirdparty/pulumi`
submodule. Fetching a new upstream version is a repo-wide pin bump, not just a
submodule move.

### 1. Fetch the new upstream source

Get the version already committed in this repo:

```bash
git submodule update --init --depth 1 thirdparty/pulumi
```

Move the pin to a newer upstream tag (this fetches tags and checks out
`PULUMI_VERSION` inside the submodule):

```bash
make pin-pulumi-submodule PULUMI_VERSION=vX.Y.Z
```

For an exact upstream commit instead of a tag:

```bash
git -C thirdparty/pulumi fetch origin <ref-or-sha>
git -C thirdparty/pulumi checkout <ref-or-sha>
```

Commit the updated `thirdparty/pulumi` gitlink with the rest of the bump.

### 2. Move the other version pins together

Search the files below for the old version string and update every match.
These pins otherwise drift independently of the submodule:

- `Makefile` — `PULUMI_VERSION`
- `pulumi-language-dart/go.mod` / `go.sum` and `integration_tests/go.mod` /
  `go.sum` — Pulumi module versions (use `go mod edit` / `go mod tidy` in each
  module; a newer Pulumi may also require a newer Go version)
- `devenv.nix` — Go and Pulumi tarball versions and hashes
- `.github/workflows/dart-ci.yml`, `.github/workflows/dart-provider-updates.yml`
  — `PULUMI_VERSION` env
- `docs/ci-devenv.md` — documented pinned version

### 3. Check protobuf drift

Generated Dart stubs live in `packages/pulumi-dart/lib/src/pulumirpc`. They are
regenerated from `thirdparty/pulumi/proto` with `protoc` (requires `protoc`
and the Dart `protoc_plugin`; `make install` activates the plugin):

```bash
make generate
git diff --exit-code -- packages/pulumi-dart/lib/src/pulumirpc
```

A non-empty diff means the committed stubs are stale for the pinned submodule:
review and commit the regenerated stubs, then fix any resulting compile errors
in the SDK, provider authoring server, or generator. The Dart CI
`proto-regeneration` job runs exactly these two commands, so this diff is the
local equivalent of that CI check. There is no `repodoc` command for this.

### 4. Classify conformance drift, then refresh snapshots

There is no `repodoc` command for conformance drift either. The check lives in
`TestLanguageConformance` in `pulumi-language-dart/language_test.go`: it fetches
the upstream test list from the pinned submodule and requires every test to be
classified in exactly one of:

- `passingConformanceTests` — must run and pass, or
- `unsupportedConformanceTests` — explicit skip with a reason.

The test fails if upstream adds an unclassified test, removes a classified
test, or a test appears in both lists. So after fetching a new pin, classify
new/removed tests first, then refresh snapshots (one case, then the full
suite) and re-run without accept mode. See
[`CONTRIBUTING.md`](../CONTRIBUTING.md#generate-language-conformance-testdata)
for the exact commands.

## Six-month audit: 2026-02-23 through 2026-08-23

The first audit covers 76 releases across `pulumi/pulumi`,
`pulumi/pulumi-dotnet`, and `pulumi/pulumi-java`, plus the retained provider
repositories. The following high-signal core items require action or an explicit
parity decision.

| Upstream change | Dart status | Next action |
| --- | --- | --- |
| Double-underscore property preservation | Present | Covered by serializer round-trip tests. |
| [`CustomTimeouts.read`](https://github.com/pulumi/pulumi/pull/23459) | Present | Covered across resource options, transforms, provider authoring, and policy types. |
| [`Output.recover`](https://github.com/pulumi/pulumi/pull/23642) | Present | Typed recovery and metadata propagation are covered by focused tests. |
| [Failed registrations produce faulted outputs](https://github.com/pulumi/pulumi/pull/23844) | Present | Existing failed-registration tests verify pending outputs fault before errors are rethrown. |
| [Output invoke dependency inference](https://github.com/pulumi/pulumi/pull/24054) | Present | Keep the existing Dart dependency/preview tests. |
| [`onError` resource hooks](https://github.com/pulumi/pulumi/pull/23839) | Present | No action. |
| [Language host cancellation](https://github.com/pulumi/pulumi/releases/tag/v3.229.0) | Present | No action. |
| [`RunPlugin2` language RPC](https://github.com/pulumi/pulumi/releases/tag/v3.229.0) | Not applicable | The RPC was removed from the current upstream protocol before the Dart protocol refresh. |
| [Extension-parameterized packages](https://github.com/pulumi/pulumi/pull/23579) | Present | Generator registration, protocol mapping, and deployment-scoped reference caching are covered end to end. |
| [`multiArgumentInputs`](https://github.com/pulumi/pulumi/pull/23571) | Present | Schema-declared positional order and generated invoke signatures are covered end to end. |

Provider findings are classified differently:

- `provider-runtime`: inherited by installing the updated provider plugin;
- `provider-sdk`: hand-written overlays or language-specific helpers requiring
  a Dart parity decision;
- `codegen` and `protocol`: may require generator or host work;
- ordinary resource additions are omitted because schema regeneration owns them.

`libvirt` is intentionally absent from the overlay ledger: its schema points to
the upstream Terraform provider rather than a Pulumi repository containing
language SDK or overlay code.

The AWS `v7.41.0` NodeJS-only overlays were reviewed and require no Dart work:
they restore deprecated Node compatibility APIs. The AWSX ECR fixes in
[#2058](https://github.com/pulumi/pulumi-awsx/pull/2058) and
[#1943](https://github.com/pulumi/pulumi-awsx/pull/1943) are component-provider
runtime fixes inherited through the provider rather than Dart SDK changes.
