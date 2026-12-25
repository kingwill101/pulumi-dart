# pulumi_digitalocean

[![pub.dev](https://img.shields.io/pub/v/pulumi_digitalocean.svg)](https://pub.dev/packages/pulumi_digitalocean)
[![Dart source](https://img.shields.io/badge/Dart-source-0175C2)](https://github.com/kingwill101/pulumi-dart/tree/master/packages/sdks/digitalocean)

A Pulumi package for creating and managing DigitalOcean cloud resources.

[Stack example](https://github.com/kingwill101/pulumi-dart/blob/master/packages/sdks/digitalocean/example/main.dart) · [Dart API](https://pub.dev/documentation/pulumi_digitalocean/latest/) · [Pulumi Registry](https://www.pulumi.com/registry/packages/digitalocean/) · [Upstream provider](https://github.com/pulumi/pulumi-digitalocean)

## Installation

Start with the [Pulumi Dart quickstart](https://github.com/kingwill101/pulumi-dart#quickstart)
to install the CLI and Dart language host.

For the published SDK, run this in your Pulumi Dart project.

~~~sh
dart pub add pulumi pulumi_digitalocean
~~~

## Example

This program matches the SDK source linked above. For a published version,
check its Dart API for available arguments and outputs.

<!-- example:start -->
~~~dart
import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_digitalocean/index.dart' as pulumi_digitalocean_index;

class DigitaloceanStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  DigitaloceanStack() {
    final tag = pulumi_digitalocean_index.Tag(
      'tag',
      args: .new(name: .input('pulumi-dart-example')),
    );

    _outputProperties = [
      pulumi.OutputProperty(
        'tagId',
        pulumi.output(tag.id).apply<Object?>((value) => value),
      ),
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => DigitaloceanStack());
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
  pulumi_digitalocean:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/sdks/digitalocean
      ref: master
dependency_overrides:
  pulumi:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/pulumi-dart
      ref: master
~~~
