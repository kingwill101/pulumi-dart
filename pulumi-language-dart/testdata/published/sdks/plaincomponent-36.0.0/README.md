# pulumi_plaincomponent

[![pub.dev](https://img.shields.io/pub/v/pulumi_plaincomponent.svg)](https://pub.dev/packages/pulumi_plaincomponent)
[![Dart source](https://img.shields.io/badge/Dart-source-0175C2)](https://github.com/kingwill101/pulumi-dart/tree/master/packages/sdks/plaincomponent)

Dart SDK for the Pulumi plaincomponent provider.

[Stack example](https://github.com/kingwill101/pulumi-dart/blob/master/packages/sdks/plaincomponent/example/lib/stack.dart) · [Dart API](https://pub.dev/documentation/pulumi_plaincomponent/latest/) · [Pulumi Registry](https://www.pulumi.com/registry/packages/plaincomponent/)

## Installation

Start with the [Pulumi Dart quickstart](https://github.com/kingwill101/pulumi-dart#quickstart)
to install the CLI and Dart language host.

For the published SDK, run this in your Pulumi Dart project.

~~~sh
dart pub add pulumi pulumi_plaincomponent
~~~

## Example

This program matches the SDK source linked above. For a published version,
check its Dart API for available arguments and outputs.

<!-- example:start -->
~~~dart
import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_plaincomponent/providers.dart' as provider;

class PlaincomponentStack extends pulumi.Stack {
  PlaincomponentStack() {
    // An explicit provider is useful when a stack needs more than one provider
    // configuration. Most programs can omit it and use the default provider.
    final configuredProvider = provider.ProviderProvider('example');

    registerOutputs({'providerUrn': configuredProvider.urn});
  }
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => PlaincomponentStack());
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
  pulumi_plaincomponent:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/sdks/plaincomponent
      ref: master
dependency_overrides:
  pulumi:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/pulumi-dart
      ref: master
~~~
