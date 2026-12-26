# pulumi_archive

[![pub.dev](https://img.shields.io/pub/v/pulumi_archive.svg)](https://pub.dev/packages/pulumi_archive)
[![Dart source](https://img.shields.io/badge/Dart-source-0175C2)](https://github.com/kingwill101/pulumi-dart/tree/master/packages/sdks/archive)

A Pulumi package for creating and managing Archive cloud resources.

[Stack example](https://github.com/kingwill101/pulumi-dart/blob/master/packages/sdks/archive/example/main.dart) · [Dart API](https://pub.dev/documentation/pulumi_archive/latest/) · [Pulumi Registry](https://www.pulumi.com/registry/packages/archive/) · [Upstream provider](https://github.com/pulumi/pulumi-archive)

## Installation

Start with the [Pulumi Dart quickstart](https://github.com/kingwill101/pulumi-dart#quickstart)
to install the CLI and Dart language host.

For the published SDK, run this in your Pulumi Dart project.

~~~sh
dart pub add pulumi pulumi_archive
~~~

## Example

This program matches the SDK source linked above. For a published version,
check its Dart API for available arguments and outputs.

<!-- example:start -->
~~~dart
import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_archive/providers.dart' as provider;

class ArchiveStack extends pulumi.Stack {
  ArchiveStack() {
    // An explicit provider is useful when a stack needs more than one provider
    // configuration. Most programs can omit it and use the default provider.
    final configuredProvider = provider.ProviderProvider('example');

    registerOutputs({'providerUrn': configuredProvider.urn});
  }
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => ArchiveStack());
}
~~~
<!-- example:end -->

## Preview the stack

Run these commands from the SDK directory containing Pulumi.yaml after
configuring the provider. Use an existing stack or create one with
`pulumi stack init dev`.

~~~sh
dart pub get
pulumi preview
~~~

Review the plan before running `pulumi up`. Deployed resources can incur
charges. Use `pulumi destroy` to remove the resources when finished.

## Use the SDK from Git

This SDK is generated from the upstream Pulumi provider schema. To use
the source version, merge these entries into your project’s pubspec.yaml.
The override keeps the SDK and your stack on the same runtime source.

~~~yaml
dependencies:
  pulumi: any
  pulumi_archive:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/sdks/archive
      ref: master
dependency_overrides:
  pulumi:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/pulumi-dart
      ref: master
~~~
