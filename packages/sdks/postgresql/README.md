# pulumi_postgresql

[![pub.dev](https://img.shields.io/pub/v/pulumi_postgresql.svg)](https://pub.dev/packages/pulumi_postgresql)
[![Dart source](https://img.shields.io/badge/Dart-source-0175C2)](https://github.com/kingwill101/pulumi-dart/tree/master/packages/sdks/postgresql)

A Pulumi package for creating and managing postgresql cloud resources.

[Stack example](https://github.com/kingwill101/pulumi-dart/blob/master/packages/sdks/postgresql/example/main.dart) · [Dart API](https://pub.dev/documentation/pulumi_postgresql/latest/) · [Pulumi Registry](https://www.pulumi.com/registry/packages/postgresql/) · [Upstream provider](https://github.com/pulumi/pulumi-postgresql)

## Installation

Start with the [Pulumi Dart quickstart](https://github.com/kingwill101/pulumi-dart#quickstart)
to install the CLI and Dart language host.

For the published SDK, run this in your Pulumi Dart project.

~~~sh
dart pub add pulumi pulumi_postgresql
~~~

## Example

This program matches the SDK source linked above. For a published version,
check its Dart API for available arguments and outputs.

<!-- example:start -->
~~~dart
import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_postgresql/index.dart' as pulumi_postgresql_index;

class PostgresqlStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  PostgresqlStack() {
    final database = pulumi_postgresql_index.Database(
      'database',
      args: .new(name: .input('pulumi_dart_example')),
    );

    _outputProperties = [
      pulumi.OutputProperty(
        'databaseName',
        pulumi.output(database.name).apply<Object?>((value) => value),
      ),
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => PostgresqlStack());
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
  pulumi_postgresql:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/sdks/postgresql
      ref: master
dependency_overrides:
  pulumi:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/pulumi-dart
      ref: master
~~~
