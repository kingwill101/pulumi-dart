# Pulumi for Dart

[![pub.dev](https://img.shields.io/pub/v/pulumi.svg?label=pulumi%20on%20pub.dev)](https://pub.dev/packages/pulumi)
[![Dart source](https://img.shields.io/badge/Dart-source-0175C2)](https://github.com/kingwill101/pulumi-dart/tree/master/packages/pulumi-dart)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](https://github.com/kingwill101/pulumi-dart/blob/master/packages/pulumi-dart/LICENSE)

Use the `pulumi` package to define stacks, read configuration, and export
resource outputs in Dart. The Pulumi CLI runs your program through the
`pulumi-language-dart` language host.

**[Start from a template](#start-from-a-template)** ·
[Dart API](https://pub.dev/documentation/pulumi/latest/) ·
[Examples](https://github.com/kingwill101/pulumi-dart/tree/master/examples) ·
[Providers](#provider-sdks)

## Install

You need [Dart](https://dart.dev/get-dart) `>=3.13.0 <4.0.0` and the
[Pulumi CLI](https://www.pulumi.com/docs/iac/download-install/).

### Start from a template

The minimal template creates a Dart project and a stack named `dev`.
It exports a greeting without creating cloud resources. Install the
language host first so `pulumi new` can run Dart.

```bash
dart pub global activate pulumi
export PATH="$HOME/.pub-cache/bin:$HOME/.local/bin:$PATH"
pulumi-dart install-language-host
command -v pulumi-language-dart
```

The following commands switch Pulumi to local state storage. Keep the
passphrase you choose for future updates.

```bash
mkdir pulumi-dart-quickstart && cd pulumi-dart-quickstart
pulumi login --local
pulumi new https://github.com/kingwill101/pulumi-dart/tree/master/templates/dart-minimal \
  --yes --name pulumi-dart-quickstart --stack dev --secrets-provider passphrase
dart pub add pulumi
pulumi preview
pulumi up
pulumi stack output message
```

Expect `hello from dart`. Edit `lib/stack.dart` to change the greeting,
or browse [other templates](https://github.com/kingwill101/pulumi-dart/tree/master/templates).

### Add the SDK to an existing project

In an existing Dart project, add the SDK and run its bundled installer.

```bash
dart pub add pulumi
dart run pulumi:pulumi_dart install-language-host
export PATH="$HOME/.local/bin:$PATH"
command -v pulumi-language-dart
```

The installer downloads the language host for your platform into
`$HOME/.local/bin`. Add the export to your shell profile to keep the host
available in new terminals.

### Installer options

- To use the helper outside a project, run `dart install pulumi` or
  `dart pub global activate pulumi`. Add the reported bin directory to
  `PATH`, then run `pulumi-dart install-language-host`.
- With FVM, run `fvm dart run pulumi:pulumi_dart install-language-host`
  from the project directory.
- Use `--version <tag>` to select a host release, `--install-dir <dir>`
  to change the destination, or `--repo <owner/repo>` to select a repository.
  The installer script's `--ref <git-ref>` takes precedence over
  `PULUMI_DART_INSTALLER_REF`.

## Agent skill

With `pulumi` as a direct dependency, install the
[pulumi-stacks skill](skills/pulumi-stacks/SKILL.md) from your project directory.

```bash
dart run skills@ get -p pulumi
```

## Minimal Pulumi program

In a project with `runtime: dart` in `Pulumi.yaml`, save this program as
`bin/main.dart`. It reads an optional name and exports a greeting.

```dart
import 'package:pulumi/pulumi.dart';

class MyStack extends Stack {
  MyStack() {
    final config = Config();
    final name = config.get('name') ?? 'world';
    registerOutputs({'message': Output.create<Object?>('hello-$name')});
  }
}

Future<void> main() async {
  await Deployment.runOrThrow(() => MyStack());
}
```

With a stack selected, set the name and check the resulting output.

```bash
pulumi config set name dart
pulumi preview
pulumi up
pulumi stack output message  # hello-dart
```

## Example with a provider SDK

The [Random provider](https://pub.dev/packages/pulumi_random) generates
a pet name without cloud credentials. Add the package, replace
`bin/main.dart` with the program below, and run `pulumi up`.

```bash
dart pub add pulumi_random
```

```dart
import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_random/index.dart' as random;

class AppStack extends pulumi.Stack {
  AppStack() {
    final pet = random.RandomPet(
      'pet',
      args: .new(prefix: .fromValue('dart')),
    );
    registerOutputs({'petName': pet.id});
  }
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => AppStack());
}
```

Read the generated name with `pulumi stack output petName`.
Dart infers the argument class in `.new(...)`. The `.fromValue('dart')`
expression wraps the prefix as a Pulumi input.

## Provider SDKs

Search [pub.dev](https://pub.dev/packages?q=pulumi) for `pulumi_<provider>`,
such as `pulumi_aws`. If the SDK isn't on pub.dev, [search GitHub](https://github.com/search?q=pulumi_libvirt+path%3Apubspec.yaml&type=code)
using the package name in place of `pulumi_libvirt` and add it as a Git dependency.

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

See the [provider guide](https://github.com/kingwill101/pulumi-dart#providers)
for a Git dependency example and instructions for generating a local SDK.

When passing file paths to a provider, use `pulumi.projectPath(...)` to
resolve them against the project root. Provider plugins can run in a
different working directory.

## Core concepts

- **Stacks** group resources for a deployment. Create resources in a
  `Stack` subclass and expose results with `registerOutputs`.
- **Inputs and outputs** connect resources. Pass an output as an input to
  another resource, or use `apply` and `Output.tuple` to transform values
  while preserving dependencies.
- **Configuration** comes from the current project with `Config()` or a
  named namespace with `Config('pkg')`. Use `get` for optional settings
  and `require` for required ones.
- **Resource options** control relationships and lifecycle. For example,
  `dependsOn` adds explicit dependencies and `protect` prevents deletion.

## Additional libraries in this package

### Automation API

Import `package:pulumi/automation.dart` to drive Pulumi CLI workflows
(`up`, `preview`, `destroy`, config, stack lifecycle) from Dart programs.
See [`example/automation_cli_example.dart`](https://github.com/kingwill101/pulumi-dart/blob/master/packages/pulumi-dart/example/automation_cli_example.dart).

### Dynamic resource APIs

Import `package:pulumi/dynamic.dart` for provider-like behavior inside a
Pulumi program without publishing a separate provider plugin.
See [`example/dynamic_resource_example.dart`](https://github.com/kingwill101/pulumi-dart/blob/master/packages/pulumi-dart/example/dynamic_resource_example.dart).

### Provider authoring APIs

Import `package:pulumi/provider.dart` when implementing a Pulumi provider
plugin in Dart. See [`example/provider_authoring_example.dart`](https://github.com/kingwill101/pulumi-dart/blob/master/packages/pulumi-dart/example/provider_authoring_example.dart).

## Repository and support

- [Source repository](https://github.com/kingwill101/pulumi-dart)
- [Issue tracker](https://github.com/kingwill101/pulumi-dart/issues)
- [Contributing guide](https://github.com/kingwill101/pulumi-dart/blob/master/CONTRIBUTING.md)
