# pulumi_azure_native

[![pub.dev](https://img.shields.io/pub/v/pulumi_azure_native.svg)](https://pub.dev/packages/pulumi_azure_native)
[![Dart source](https://img.shields.io/badge/Dart-source-0175C2)](https://github.com/kingwill101/pulumi-dart/tree/master/packages/sdks/azure-native)

A native Pulumi package for creating and managing Azure resources.

[Stack example](https://github.com/kingwill101/pulumi-dart/blob/master/packages/sdks/azure-native/example/main.dart) · [Dart modules](https://github.com/kingwill101/pulumi-dart/tree/master/packages/sdks/azure-native/lib) · [Pulumi Registry](https://www.pulumi.com/registry/packages/azure-native/) · [Upstream provider](https://github.com/pulumi/pulumi-azure-native)

## Installation

Start with the [Pulumi Dart quickstart](https://github.com/kingwill101/pulumi-dart#quickstart)
to install the CLI and Dart language host.

For the published SDK, run this in your Pulumi Dart project.

~~~sh
dart pub add pulumi pulumi_azure_native
~~~

## Example

This program matches the SDK source linked above. For a published version,
check its Dart API for available arguments and outputs.

<!-- example:start -->
~~~dart
import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_azure_native/resources.dart' as resources;

class AzureNativeStack extends pulumi.Stack {
  AzureNativeStack() {
    final resourceGroup = resources.ResourceGroup('resource-group');
    registerOutputs({'resourceGroupName': resourceGroup.name});
  }
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => AzureNativeStack());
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
  pulumi_azure_native:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/sdks/azure-native
      ref: master
dependency_overrides:
  pulumi:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/pulumi-dart
      ref: master
~~~
