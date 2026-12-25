# pulumi_terraform

[![pub.dev](https://img.shields.io/pub/v/pulumi_terraform.svg)](https://pub.dev/packages/pulumi_terraform)
[![Dart source](https://img.shields.io/badge/Dart-source-0175C2)](https://github.com/kingwill101/pulumi-dart/tree/master/packages/sdks/terraform)

The Terraform provider for Pulumi lets you consume the outputs contained in Terraform state from your Pulumi programs.

[Stack example](https://github.com/kingwill101/pulumi-dart/blob/master/packages/sdks/terraform/example/main.dart) · [Dart API](https://pub.dev/documentation/pulumi_terraform/latest/) · [Pulumi Registry](https://www.pulumi.com/registry/packages/terraform/) · [Upstream provider](https://github.com/pulumi/pulumi-terraform)

## Installation

Start with the [Pulumi Dart quickstart](https://github.com/kingwill101/pulumi-dart#quickstart)
to install the CLI and Dart language host.

For the published SDK, run this in your Pulumi Dart project.

~~~sh
dart pub add pulumi pulumi_terraform
~~~

## Example

This program matches the SDK source linked above. For a published version,
check its Dart API for available arguments and outputs.

<!-- example:start -->
Copy example/terraform.tfstate to the project root. The sample state exports a message.

~~~dart
import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_terraform/state.dart' as terraform;

class TerraformStack extends pulumi.Stack {
  TerraformStack() {
    final state = pulumi.output(
      terraform.getLocalReference(.new(path: .fromValue('terraform.tfstate'))),
    );
    registerOutputs({
      'message': state.apply((result) => result.outputs['message']),
    });
  }
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => TerraformStack());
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
  pulumi_terraform:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/sdks/terraform
      ref: master
dependency_overrides:
  pulumi:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/pulumi-dart
      ref: master
~~~
