# pulumi_random

[![pub.dev](https://img.shields.io/pub/v/pulumi_random.svg)](https://pub.dev/packages/pulumi_random)
[![Dart source](https://img.shields.io/badge/Dart-source-0175C2)](https://github.com/kingwill101/pulumi-dart/tree/master/packages/sdks/random)

A Pulumi package to safely use randomness in Pulumi programs.

[Stack example](https://github.com/kingwill101/pulumi-dart/blob/master/packages/sdks/random/example/main.dart) · [Dart API](https://pub.dev/documentation/pulumi_random/latest/) · [Pulumi Registry](https://www.pulumi.com/registry/packages/random/) · [Upstream provider](https://github.com/pulumi/pulumi-random)

## Installation

Start with the [Pulumi Dart quickstart](https://github.com/kingwill101/pulumi-dart#quickstart)
to install the CLI and Dart language host.

For the published SDK, run this in your Pulumi Dart project.

~~~sh
dart pub add pulumi pulumi_random
~~~

## Example

This program matches the SDK source linked above. For a published version,
check its Dart API for available arguments and outputs.

<!-- example:start -->
You can run this stack without cloud credentials.

~~~dart
import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_random/index.dart' as pulumi_random_index;

class RandomStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  RandomStack() {
    final pet = pulumi_random_index.RandomPet(
      'pet',
      args: .new(length: .input(2)),
    );

    _outputProperties = [
      pulumi.OutputProperty(
        'petName',
        pulumi.output(pet.id).apply<Object?>((value) => value),
      ),
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => RandomStack());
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
  pulumi_random:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/sdks/random
      ref: master
dependency_overrides:
  pulumi:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/pulumi-dart
      ref: master
~~~
