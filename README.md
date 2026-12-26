# Pulumi Dart

[![pub.dev](https://img.shields.io/pub/v/pulumi.svg?label=pulumi%20on%20pub.dev)](https://pub.dev/packages/pulumi)
[![Language host](https://img.shields.io/github/v/release/kingwill101/pulumi-dart?label=language%20host)](https://github.com/kingwill101/pulumi-dart/releases/latest)
[![Dart CI](https://github.com/kingwill101/pulumi-dart/actions/workflows/dart-ci.yml/badge.svg?branch=master)](https://github.com/kingwill101/pulumi-dart/actions/workflows/dart-ci.yml)
[![License: Apache 2.0](https://img.shields.io/badge/license-Apache%202.0-blue.svg)](LICENSE)

Write infrastructure in Dart and use Pulumi to preview and deploy changes.
This community-maintained project includes the [Dart SDK](packages/pulumi-dart/README.md),
the language host that runs Dart programs, and [provider SDKs](#providers).

For example, this stack creates an S3 bucket and exports its name.

```dart
import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_aws/s3.dart' as s3;

class AppStack extends pulumi.Stack {
  AppStack() {
    final bucket = s3.Bucket('website');
    registerOutputs({'bucketName': bucket.bucket});
  }
}
```

**[Quickstart](#quickstart)** · [Examples](examples/README.md) ·
[Providers](#providers) · [Templates & libraries](#templates--libraries) ·
[Contributing](CONTRIBUTING.md)

## Quickstart

Install [Dart](https://dart.dev/get-dart) `>=3.13.0 <4.0.0` and the
[Pulumi CLI](https://www.pulumi.com/docs/iac/download-install/).
The minimal template exports a greeting. You can run it without a cloud
account or a local copy of this repository.

### 1. Install the language host

Install the helper CLI and add both executables to your shell's search path.

```bash
dart pub global activate pulumi
export PATH="$HOME/.pub-cache/bin:$HOME/.local/bin:$PATH"
pulumi-dart install-language-host
command -v pulumi-language-dart
```

See the [SDK installation guide](packages/pulumi-dart/README.md#install)
for other installation options and FVM instructions.

### 2. Create a project from a template

These commands switch the Pulumi CLI to local state storage and create a
stack named `dev`. Choose a passphrase when prompted and keep it for
future updates.

```bash
mkdir pulumi-dart-quickstart && cd pulumi-dart-quickstart
pulumi login --local
pulumi new https://github.com/kingwill101/pulumi-dart/tree/master/templates/dart-minimal \
  --yes --name pulumi-dart-quickstart --stack dev --secrets-provider passphrase
dart pub add pulumi
```

### 3. Preview and deploy

```bash
pulumi preview
pulumi up
pulumi stack output message
```

You should see `hello from dart`. Change the greeting in `lib/stack.dart`
and run `pulumi up` again. To create your first resource, try the
[Random provider example](packages/pulumi-dart/README.md#example-with-a-provider-sdk).

When you're finished, run `pulumi destroy` followed by `pulumi stack rm dev`.

## Providers

Search [pub.dev](https://pub.dev/packages?q=pulumi) for `pulumi_<provider>`,
such as `pulumi_aws`. If the SDK isn't on pub.dev, [search GitHub](https://github.com/search?q=pulumi_libvirt+path%3Apubspec.yaml&type=code)
using the package name in place of `pulumi_libvirt` and add it as a Git dependency.

For the S3 example above, run `dart pub add pulumi pulumi_aws`.

**Cloud platforms** —
[pulumi_aws](https://pub.dev/packages/pulumi_aws) ·
[pulumi_aws_apigateway](https://pub.dev/packages/pulumi_aws_apigateway) ·
[pulumi_awsx](https://pub.dev/packages/pulumi_awsx) ·
[pulumi_azure](https://pub.dev/packages/pulumi_azure) ·
[pulumi_azure_native](https://pub.dev/packages/pulumi_azure_native) ·
[pulumi_azuread](https://pub.dev/packages/pulumi_azuread) ·
[pulumi_gcp](https://pub.dev/packages/pulumi_gcp) ·
[pulumi_google_native](https://pub.dev/packages/pulumi_google_native) ·
[pulumi_cloudflare](https://pub.dev/packages/pulumi_cloudflare) ·
[pulumi_digitalocean](https://pub.dev/packages/pulumi_digitalocean) ·
[pulumi_hcloud](https://pub.dev/packages/pulumi_hcloud) ·
[pulumi_kubernetes](https://pub.dev/packages/pulumi_kubernetes) ·
[pulumi_eks](https://pub.dev/packages/pulumi_eks)

**Databases & platforms** —
[pulumi_mysql](https://pub.dev/packages/pulumi_mysql) ·
[pulumi_postgresql](https://pub.dev/packages/pulumi_postgresql) ·
[pulumi_appwrite](https://pub.dev/packages/pulumi_appwrite)

**Utilities** —
[pulumi_random](https://pub.dev/packages/pulumi_random) ·
[pulumi_tls](https://pub.dev/packages/pulumi_tls) ·
[pulumi_terraform](https://pub.dev/packages/pulumi_terraform) ·
[pulumi_archive](https://pub.dev/packages/pulumi_archive) ·
[pulumi_command](https://pub.dev/packages/pulumi_command) ·
[pulumi_docker](https://pub.dev/packages/pulumi_docker) ·
[pulumi_docker_build](https://pub.dev/packages/pulumi_docker_build) ·
[pulumi_pulumiservice](https://pub.dev/packages/pulumi_pulumiservice)

### Other installation options

Use Git for the unpublished libvirt SDK. Add this dependency to `pubspec.yaml`.

```yaml
dependencies:
  pulumi_libvirt:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/sdks/libvirt
```

You can also generate a local SDK from a provider name, a specific
version, or a schema file. Choose one of these commands in a Pulumi project.

```bash
pulumi package add random
pulumi package add aws@7.20.0
pulumi package add ./provider.schema.json
```

## Templates & libraries

Start with a [project template](templates/README.md) or add a library
to an existing project.

- [pulumi_aws_app_platform](https://pub.dev/packages/pulumi_aws_app_platform) —
  deploy containerized Dart services on AWS (ECR + ECS/Fargate + ALB)
- [pulumi_dart_faas](https://pub.dev/packages/pulumi_dart_faas) — Dart
  functions on AWS Lambda and GCP Cloud Run
- [pulumi_dart_build](https://pub.dev/packages/pulumi_dart_build) — local
  Dart/Flutter builds (`dart compile`, `dart build cli`,
  `flutter build web`/`bundle`) as Pulumi components

The core SDK also includes an
[Automation API](packages/pulumi-dart/README.md#automation-api),
[dynamic resources](packages/pulumi-dart/README.md#dynamic-resource-apis),
and [provider authoring](packages/pulumi-dart/README.md#provider-authoring-apis).

## Agent skills

The core SDK, policy, build, FaaS, and AWS app platform packages include
[Dart package skills](https://dart.dev/ai/package-skills). Run
`dart run skills@ get` in your project to choose skills from direct
dependencies, or `dart run skills@ get -p pulumi` for the core SDK.

## Development

From a local clone, use [devenv](https://devenv.sh) to load the
repository's Go, Dart, and Pulumi toolchain.

```bash
git submodule update --init --recursive
devenv shell
dart pub get && dart analyze && dart test
```

Run `repodoc --help` for provider updates, example maintenance, and
integration tests. See the [contributing guide](CONTRIBUTING.md) and
[upstream maintenance guide](docs/upstream-maintenance.md) for details.

| Path | Contents |
| --- | --- |
| `packages/pulumi-dart` | Core Dart SDK and helper CLI |
| `pulumi-language-dart` | Language host, code generator, conformance driver |
| `packages/sdks` | Generated provider SDKs and tracked schemas |
| `packages/pulumi-dart-build` | Local Dart/Flutter build components |
| `packages/pulumi-dart-faas` | Dart FaaS components (AWS/GCP) |
| `packages/pulumi-aws-app-platform` | AWS app-platform components |
| `repodoc` | Repository maintenance CLI |
| `templates` · `examples` · `integration_tests` | `pulumi new` templates · runnable examples · integration harness |

## Support

[Report a bug or request a feature](https://github.com/kingwill101/pulumi-dart/issues).
For general Pulumi questions, see the [Pulumi documentation](https://www.pulumi.com/docs/).
