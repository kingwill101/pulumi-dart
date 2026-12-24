# Pulumi Dart

Pulumi Dart is a community-maintained Pulumi language runtime, core SDK, and
provider SDK ecosystem for defining infrastructure in Dart.

The repository contains:

- the `pulumi-language-dart` language host and Dart code generator;
- the [`pulumi`](packages/pulumi-dart/README.md) core SDK;
- generated provider SDKs under [`packages/sdks`](packages/sdks);
- Automation API, dynamic-resource, and provider-authoring support;
- application and serverless building blocks; and
- templates, examples, conformance tests, and repository-maintenance tooling.

> [!IMPORTANT]
> Dart support is community maintained rather than an officially supported
> Pulumi language. Please report compatibility problems in this repository.

## Contents

- [Requirements](#requirements)
- [Install](#install)
- [Quickstart](#quickstart)
- [Provider SDKs](#provider-sdks)
- [Templates and libraries](#templates-and-libraries)
- [Repository development](#repository-development)
- [Upstream drift and test fixtures](#upstream-drift-and-test-fixtures)
- [Continuous integration and releases](#continuous-integration-and-releases)
- [Repository layout](#repository-layout)
- [Contributing and support](#contributing-and-support)

## Requirements

- Dart SDK `>=3.13.0 <4.0.0`
- the [Pulumi CLI](https://www.pulumi.com/docs/iac/download-install/)
- `pulumi-language-dart` on `PATH`

## Install

Install the Dart SDK package and its helper command, then use that command to
install the matching language host:

```bash
dart pub global activate pulumi
pulumi-dart install-language-host
```

Verify the installation:

```bash
dart --version
pulumi version
pulumi-language-dart -help
```

Pub-generated executable launchers need a real `dart` executable on `PATH`; a
shell alias such as `alias dart="fvm dart"` is not inherited. With FVM, use:

```bash
fvm exec pulumi-dart install-language-host
```

The language host can also be installed directly from a release:

```bash
curl -fsSL https://raw.githubusercontent.com/kingwill101/pulumi-dart/master/scripts/install-pulumi-language-dart.sh | bash
```

See the [core package documentation](packages/pulumi-dart/README.md) for
installer version, repository, and destination overrides.

## Quickstart

Create a project from the minimal Dart template:

```bash
pulumi new https://github.com/kingwill101/pulumi-dart/tree/master/templates/dart-minimal \
  --yes \
  --name pulumi-dart-quickstart \
  --stack dev \
  --secrets-provider passphrase
```

The essential project files are a `Pulumi.yaml`, a Dart `pubspec.yaml`, and a
Dart entrypoint under `bin/`. A small stack looks like this:

```dart
import 'package:pulumi/pulumi.dart';

class QuickstartStack extends Stack {
  QuickstartStack() {
    registerOutputs({
      'message': Output.create<Object?>('hello from Dart'),
    });
  }
}

Future<void> main() async {
  await Deployment.runOrThrow(() => QuickstartStack());
}
```

Install dependencies and deploy:

```bash
dart pub get
pulumi preview
pulumi up
```

Clean up the stack when finished:

```bash
pulumi destroy
```

## Provider SDKs

Generated packages live under `packages/sdks/<provider>`. The repository tracks
SDKs for AWS, Azure, GCP, Kubernetes, Random, TLS, and other commonly used
providers. Browse [`packages/sdks`](packages/sdks) for the current set.

Use a published SDK normally:

```bash
dart pub add pulumi
dart pub add pulumi_random
```

Packages that have not yet been published can be consumed from Git:

```yaml
dependencies:
  pulumi:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/pulumi-dart
  pulumi_random:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/sdks/random
```

Pulumi can also generate a Dart SDK into the current project from a provider
name, version, or local schema:

```bash
pulumi package add random
pulumi package add aws@7.20.0
pulumi package add ./provider.schema.json
```

### Writing resource inputs in Dart 3.13

Dart can infer the argument class and input types from the resource constructor.
For example, with `package:pulumi_aws/s3.dart` imported as `s3`, a stack can
declare a bucket like this.

```dart
final bucket = s3.Bucket(
  'website',
  args: .new(forceDestroy: .input(false)),
);
```

`.input(...)` accepts a plain value, an existing input, or an output. When
passing a plain value, `.fromValue(...)` also checks its type at compile time.

Kubernetes accepts a named or numbered target port. With
`package:pulumi/pulumi.dart` imported as `pulumi` and
`package:pulumi_kubernetes/core.dart` as `core`, use either
`StringOrInt.string` or `StringOrInt.integer`.

```dart
final port = core.ServicePort(
  port: .fromValue(80),
  targetPort: const pulumi.StringOrInt.string('http').input(),
);

final description = port.targetPortValue?.apply<String>((target) => switch (target) {
  pulumi.StringOrIntString(:final value) => 'Named port $value',
  pulumi.StringOrIntInteger(:final value) => 'Port $value',
  null => 'No target port',
});
```

The typed getter preserves Pulumi output dependencies, secrets and unknown
values. AWS API Gateway's `Route.indexValue` uses `StringOrBool` for a file
name or a boolean flag. Existing calls such as `targetPort: .input(8080)`
continue to work.

Some properties accept two different shapes, such as a single IAM action or
a list of actions. Their typed getters expose `Union<A, B>`. Use `match` to
handle both alternatives while preserving the surrounding Pulumi output.

```dart
// Import package:pulumi_aws/iam.dart as iam.
final statement = iam.PolicyStatement(
  effect: .input(iam.PolicyStatementEffect.aLLOW),
  action: .input(['s3:GetObject', 's3:ListBucket']),
);
final actions = statement.actionValue?.apply<List<String>>(
  (value) => value?.match<List<String>>(
    (single) => [single],
    (multiple) => multiple,
  ) ?? const <String>[],
);
```

The getter leaves the original wire field unchanged. For a property that
can hold a boolean or a nested object, such as EKS `ClusterArgs.fargate`,
`fargateValue` accepts a decoded map or an existing `FargateProfile` as the
object alternative. Two objects with no discriminator share the same wire
shape, so the generator leaves those fields open.

For a property with a complete discriminator mapping to local object
types, the SDK also generates a sealed union alongside its argument class.
For example, Azure Native's `DataConnectorPropertiesCredentialsUnion.fromMap`
selects a credentials variant by the `kind` field. Pass the resulting value
directly to `DataConnectorProperties(credentials: value)`. Read the typed
variant with `await properties.credentialsValue.getValue()` and use an
exhaustive `switch` to inspect it. The typed factory throws `FormatException` for an
unknown tag. The original input field still accepts a wire map through
`.input(...)` for variants introduced by newer providers.

Typed getters preserve nested lists and maps. For example, a map of lists
whose elements are strings or integers has a typed view of
`Map<String, List<pulumi.StringOrInt>>`. For an input field, resolve the
outer output once to read the collection. The original field and its wire
format stay unchanged.

## Templates and libraries

Maintained project templates are documented in
[`templates/README.md`](templates/README.md):

- `dart-minimal` for a minimal stack;
- `dart-random` for an additional starter stack;
- `dart-aws-app-platform` for ECS/Fargate applications; and
- `dart-aws-faas` for AWS Lambda workloads.

Higher-level packages include:

- [`pulumi_aws_app_platform`](packages/pulumi-aws-app-platform/README.md) for
  containerized Dart services on AWS; and
- [`pulumi_dart_faas`](packages/pulumi-dart-faas/README.md) for AWS Lambda and
  GCP Cloud Run deployment patterns.

The core SDK also exposes:

- [Automation API](packages/pulumi-dart/README.md#automation-api);
- [dynamic resources](packages/pulumi-dart/README.md#dynamic-resource-apis);
  and
- [provider authoring](packages/pulumi-dart/README.md#provider-authoring-apis).

## Repository development

The checked-in devenv pins the Go, Dart, and Pulumi versions used by the
repository. After cloning, initialize submodules and enter the environment:

```bash
git submodule update --init --recursive
devenv shell
integration-check
```

Common validation commands are:

```bash
dart pub get
dart analyze
dart test
language-host-unit-test
language-codegen-test
language-conformance-test
```

Direct integration tests do not require Dagger:

```bash
repodoc integration:prewarm
repodoc integration:run --run '^TestEmptyDart$' --timeout 10m
```

The [`repodoc`](repodoc/README.md) CLI is the source of truth for repository
maintenance:

```bash
repodoc --help
repodoc schema:check
repodoc packages:docs
repodoc packages:update --provider aws
repodoc upstream:check --details
```

See [`CONTRIBUTING.md`](CONTRIBUTING.md) for validation, conformance snapshot
generation, provider maintenance, and pull-request expectations.

## Upstream drift and test fixtures

Pulumi Dart tracks two kinds of upstream change, and they should be reviewed
separately:

- **Provider schema drift** changes generated provider SDKs. Check all tracked
  providers, or focus on one provider before updating it deliberately:

  ```bash
  repodoc schema:check --fail-on-drift
  repodoc schema:check --provider aws
  repodoc packages:update --provider aws
  ```

- **Runtime and SDK drift** covers Pulumi language runtime, protocol, codegen,
  Automation API, and hand-written provider overlays. Audit release notes with:

  ```bash
  repodoc upstream:check --core-only
  repodoc upstream:check --provider aws
  repodoc upstream:check --details
  ```

  Note that `repodoc upstream:check` only audits release notes. It does not
  fetch upstream code, classify conformance tests, or regenerate protobuf
  stubs.

- **Protobuf drift** covers the generated Dart stubs in
  `packages/pulumi-dart/lib/src/pulumirpc`. Regenerate them from the pinned
  `thirdparty/pulumi/proto` sources and fail on any diff (the same check as
  the Dart CI `proto-regeneration` job; no `repodoc` command exists):

  ```bash
  make generate
  git diff --exit-code -- packages/pulumi-dart/lib/src/pulumirpc
  ```

Language conformance fixtures are generated from the Pulumi version pinned in
`thirdparty/pulumi`. Fetch that version (`git submodule update --init --depth 1
thirdparty/pulumi` for the committed pin, or `make pin-pulumi-submodule
PULUMI_VERSION=vX.Y.Z` to move it), classify any new/removed upstream tests in
`pulumi-language-dart/language_test.go` (`passingConformanceTests` vs.
`unsupportedConformanceTests` — enforced by `TestLanguageConformance`, not by
`repodoc`), then regenerate one affected case before accepting the complete
fixture set:

```bash
devenv shell -- bash -c '
  cd pulumi-language-dart
  PULUMI_ACCEPT=true go test -count=1 -v -timeout=10m \
    -run "^TestLanguageConformance$/^<upstream-test-name>$" .
'

PULUMI_ACCEPT=true devenv shell -- language-conformance-test
devenv shell -- language-conformance-test
```

Review every generated change under
`pulumi-language-dart/testdata/published`; do not edit those snapshots by hand.
Fixtures under `pulumi-language-dart/testdata/providers` and
`pulumi-language-dart/testdata/policies` are maintained inputs and should be
updated intentionally. See
[`CONTRIBUTING.md`](CONTRIBUTING.md#generate-language-conformance-testdata) and
[`docs/upstream-maintenance.md`](docs/upstream-maintenance.md) for the full
workflow and review boundaries.

## Continuous integration and releases

Pull requests are checked by two main workflows:

- **Dart CI** analyzes and tests the workspace and language host.
- **Dart Integration** builds the local language host, prewarms Dart kernels,
  computes the integration matrix, and runs the direct Go integration harness
  in shards. It does not require Dagger.

Provider schema drift is checked separately. Use `repodoc schema:check` before
regenerating packages and `repodoc packages:update --provider <name>` to update
one provider deliberately.

Provider examples are generated with `repodoc packages:docs`. The command
converts tracked `Pulumi.yaml` sources through Pulumi PCL and the Dart language
host, copies tracked `main.dart` sources directly, and skips providers without
an `example_source_path`. See
[`packages/sdks/example_sources`](packages/sdks/example_sources) for source
provenance and contribution guidance.

Tagged releases build the `pulumi-language-dart` binaries consumed by the curl
installer. Maintainers can validate the release workflow without publishing:

```bash
gh workflow run dart-release-language-host.yml \
  --ref <branch> \
  -f mode=snapshot
```

A release is published from a `v*.*.*` tag. The install script selects the
archive for the user's operating system and architecture, verifies its
checksum, and installs it under `$HOME/.local/bin` by default. See
[`scripts/install-pulumi-language-dart.sh`](scripts/install-pulumi-language-dart.sh)
for supported overrides.

## Repository layout

| Path | Contents |
| --- | --- |
| `packages/pulumi-dart` | Core Dart SDK and helper CLI |
| `pulumi-language-dart` | Language host, code generator, and conformance driver |
| `packages/sdks` | Generated provider SDKs and tracked schemas |
| `integration_tests` | Direct Go integration harness and Dart programs |
| `repodoc` | Repository maintenance and CI orchestration CLI |
| `templates` | `pulumi new` project templates |
| `examples` | Runnable SDK and infrastructure examples |
| `docs` | Maintenance, readiness, and parity documentation |

## Contributing and support

Contributions are welcome. Start with [`CONTRIBUTING.md`](CONTRIBUTING.md), and
use [GitHub Issues](https://github.com/kingwill101/pulumi-dart/issues) for bugs,
feature requests, and compatibility reports.

Pulumi product documentation is available at
[pulumi.com/docs](https://www.pulumi.com/docs/).
