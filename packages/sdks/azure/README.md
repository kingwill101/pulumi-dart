# pulumi_azure

[![pub.dev](https://img.shields.io/pub/v/pulumi_azure.svg)](https://pub.dev/packages/pulumi_azure)
[![Dart source](https://img.shields.io/badge/Dart-source-0175C2)](https://github.com/kingwill101/pulumi-dart/tree/master/packages/sdks/azure)

A Pulumi package for creating and managing Microsoft Azure cloud resources, based on the Terraform azurerm provider. We recommend using the [Azure Native provider](https://github.com/pulumi/pulumi-azure-native) to provision Azure infrastructure. Azure Native provides complete coverage of Azure resources and same-day access to new resources and resource updates.

[Stack example](https://github.com/kingwill101/pulumi-dart/blob/master/packages/sdks/azure/example/main.dart) · [Dart API](https://pub.dev/documentation/pulumi_azure/latest/) · [Pulumi Registry](https://www.pulumi.com/registry/packages/azure/) · [Upstream provider](https://github.com/pulumi/pulumi-azure)

## Installation

Start with the [Pulumi Dart quickstart](https://github.com/kingwill101/pulumi-dart#quickstart)
to install the CLI and Dart language host.

For the published SDK, run this in your Pulumi Dart project.

~~~sh
dart pub add pulumi pulumi_azure
~~~

## Example

This program matches the SDK source linked above. For a published version,
check its Dart API for available arguments and outputs.

<!-- example:start -->
~~~dart
import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_azure/core.dart' as pulumi_azure_core;

class AzureStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  AzureStack() {
    final resourceGroup = pulumi_azure_core.ResourceGroup('resource-group');

    _outputProperties = [
      pulumi.OutputProperty(
        'resourceGroupName',
        pulumi.output(resourceGroup.name).apply<Object?>((value) => value),
      ),
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => AzureStack());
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
  pulumi_azure:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/sdks/azure
      ref: master
dependency_overrides:
  pulumi:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/pulumi-dart
      ref: master
~~~
