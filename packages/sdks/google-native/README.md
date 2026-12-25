# pulumi_google_native

[![pub.dev](https://img.shields.io/pub/v/pulumi_google_native.svg)](https://pub.dev/packages/pulumi_google_native)
[![Dart source](https://img.shields.io/badge/Dart-source-0175C2)](https://github.com/kingwill101/pulumi-dart/tree/master/packages/sdks/google-native)

A native Pulumi package for creating and managing Google Cloud resources.

[Stack example](https://github.com/kingwill101/pulumi-dart/blob/master/packages/sdks/google-native/example/main.dart) · [Dart API](https://pub.dev/documentation/pulumi_google_native/latest/) · [Pulumi Registry](https://www.pulumi.com/registry/packages/google-native/) · [Upstream provider](https://github.com/pulumi/pulumi-google-native)

## Installation

Start with the [Pulumi Dart quickstart](https://github.com/kingwill101/pulumi-dart#quickstart)
to install the CLI and Dart language host.

For the published SDK, run this in your Pulumi Dart project.

~~~sh
dart pub add pulumi pulumi_google_native
~~~

## Example

This program matches the SDK source linked above. For a published version,
check its Dart API for available arguments and outputs.

<!-- example:start -->
Set the project and bucketName stack configuration keys before previewing.

~~~dart
import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_google_native/storage.dart'
    as pulumi_google_native_storage;

class GoogleNativeStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GoogleNativeStack() {
    final config = pulumi.Config();
    final project0 = config.require('project');
    final bucketName = config.require('bucketName');
    final bucket = pulumi_google_native_storage.Bucket(
      'bucket',
      args: .new(
        name: .input(bucketName),
        project: .input(project0),
        location: .input('US'),
      ),
    );

    _outputProperties = [
      pulumi.OutputProperty(
        'bucketName',
        pulumi.output(bucket.name).apply<Object?>((value) => value),
      ),
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GoogleNativeStack());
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
  pulumi_google_native:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/sdks/google-native
      ref: master
dependency_overrides:
  pulumi:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/pulumi-dart
      ref: master
~~~
