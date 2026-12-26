# Pulumi Dart

[![Core SDK on pub.dev](https://img.shields.io/pub/v/pulumi.svg?label=pub.dev)](https://pub.dev/packages/pulumi)
[![Language host release](https://img.shields.io/github/v/release/kingwill101/pulumi-dart?label=language%20host)](https://github.com/kingwill101/pulumi-dart/releases/latest)
[![Dart CI](https://github.com/kingwill101/pulumi-dart/actions/workflows/dart-ci.yml/badge.svg?branch=master)](https://github.com/kingwill101/pulumi-dart/actions/workflows/dart-ci.yml)
[![Dart Integration](https://github.com/kingwill101/pulumi-dart/actions/workflows/dart-integration.yml/badge.svg?branch=master)](https://github.com/kingwill101/pulumi-dart/actions/workflows/dart-integration.yml)
[![Repository license: Apache 2.0](https://img.shields.io/badge/license-Apache%202.0-blue.svg)](LICENSE)

Define cloud infrastructure in Dart and use Pulumi to preview, deploy, and
update it. Start with a stack that prints a message, then try a provider
like [AWS](packages/sdks/aws), [Azure](packages/sdks/azure-native), or
[Kubernetes](packages/sdks/kubernetes).

**[Quickstart](#quickstart)** · [Examples](examples/README.md) · [Provider SDKs](#provider-sdks) · [Core SDK](packages/pulumi-dart/README.md) · [Contributing](CONTRIBUTING.md)

Dart support is community maintained. Please [report compatibility issues here](https://github.com/kingwill101/pulumi-dart/issues).

## Quickstart

Your first stack exports a message without creating cloud resources. You can
run it locally without a cloud account or a clone of this repository.

### 1. Install the Dart language host

You'll need [Dart](https://dart.dev/get-dart) `>=3.13.0 <4.0.0` and the
[Pulumi CLI](https://www.pulumi.com/docs/iac/download-install/).
The language host lets the Pulumi CLI run your Dart program.

```bash
dart pub global activate pulumi
pulumi-dart install-language-host
```

<details>
<summary>Using FVM or getting a command not found error?</summary>

On macOS and Linux, add Dart's global commands and the default host installation
directory to your shell's search path.

```bash
export PATH="$HOME/.pub-cache/bin:$HOME/.local/bin:$PATH"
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

</details>

### 2. Create a project

Run these commands in a new directory. The example uses local state.
If you're already signed in to your preferred Pulumi backend, skip
`pulumi login --local` to keep using it.

```bash
mkdir pulumi-dart-quickstart
cd pulumi-dart-quickstart
pulumi login --local
pulumi new https://github.com/kingwill101/pulumi-dart/tree/master/templates/dart-minimal \
  --yes --name pulumi-dart-quickstart --stack dev --secrets-provider passphrase
dart pub get
```

When prompted, choose a passphrase and keep it for future stack operations.

### 3. Run your stack

```bash
pulumi preview
pulumi up
pulumi stack output message
```

Review the preview and confirm the update when prompted. The last command
should print `hello from dart`.

Open the Dart file in `bin/`. The template uses `registerOutputs` to make
the message available to the CLI.

```dart
import 'package:pulumi/pulumi.dart';

class AppStack extends Stack {
  AppStack() {
    registerOutputs({'message': Output.create<Object?>('hello from dart')});
  }
}

Future<void> main() async {
  await Deployment.runOrThrow(() => AppStack());
}
```

Try changing the greeting and running `pulumi up` again. Then run
`pulumi stack output message` to see your change.

When you're done, run `pulumi destroy` to remove the stack's resources.
Run `pulumi stack rm dev` if you also want to remove the empty stack.

## Provider SDKs

Generated packages live under `packages/sdks/<provider>`. The repository tracks
SDKs for AWS, Azure, GCP, Kubernetes, Random, TLS, and other commonly used
providers. Browse [`packages/sdks`](packages/sdks) for the current set.

Use a published SDK normally:

```bash
dart pub add pulumi
dart pub add pulumi_random
```

<details>
<summary>Use an unpublished SDK or generate one from a schema</summary>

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

</details>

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

<details>
<summary>Work with multiple input types in Kubernetes, AWS, and Azure</summary>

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

</details>

## Templates and libraries

Maintained project templates are documented in
[`templates/README.md`](templates/README.md):

- `dart-minimal` for a minimal stack;
- `dart-random` for an additional starter stack;
- `dart-aws-app-platform` for ECS/Fargate applications; and
- `dart-aws-faas` for AWS Lambda workloads.

Higher-level packages include:

- [`pulumi_aws_app_platform`](packages/pulumi-aws-app-platform/README.md) for
  containerized Dart services on AWS;
- [`pulumi_dart_faas`](packages/pulumi-dart-faas/README.md) for AWS Lambda and
  GCP Cloud Run deployment patterns; and
- [`pulumi_dart_build`](packages/pulumi-dart-build/README.md) for running
  local Dart/Flutter builds (`dart compile`, `dart build cli`,
  `flutter build web`/`bundle`) as Pulumi components.

The core SDK also exposes:

- [Automation API](packages/pulumi-dart/README.md#automation-api);
- [dynamic resources](packages/pulumi-dart/README.md#dynamic-resource-apis);
  and
- [provider authoring](packages/pulumi-dart/README.md#provider-authoring-apis).

## Repository development

<details>
<summary>Set up the development environment and run tests</summary>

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

</details>

<details>
<summary>Upstream compatibility and test fixtures</summary>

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

</details>

<details>
<summary>CI workflows and release process</summary>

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

</details>

<details>
<summary>Find your way around the repository</summary>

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

</details>

## Contributing and support

Contributions are welcome. Start with [`CONTRIBUTING.md`](CONTRIBUTING.md), and
use [GitHub Issues](https://github.com/kingwill101/pulumi-dart/issues) for bugs,
feature requests, and compatibility reports.

Pulumi product documentation is available at
[pulumi.com/docs](https://www.pulumi.com/docs/).
