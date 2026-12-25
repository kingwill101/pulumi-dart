# pulumi_tls

[![pub.dev](https://img.shields.io/pub/v/pulumi_tls.svg)](https://pub.dev/packages/pulumi_tls)
[![Dart source](https://img.shields.io/badge/Dart-source-0175C2)](https://github.com/kingwill101/pulumi-dart/tree/master/packages/sdks/tls)

A Pulumi package to create TLS resources in Pulumi programs.

[Stack example](https://github.com/kingwill101/pulumi-dart/blob/master/packages/sdks/tls/example/main.dart) · [Dart API](https://pub.dev/documentation/pulumi_tls/latest/) · [Pulumi Registry](https://www.pulumi.com/registry/packages/tls/) · [Upstream provider](https://github.com/pulumi/pulumi-tls)

## Installation

Start with the [Pulumi Dart quickstart](https://github.com/kingwill101/pulumi-dart#quickstart)
to install the CLI and Dart language host.

For the published SDK, run this in your Pulumi Dart project.

~~~sh
dart pub add pulumi pulumi_tls
~~~

## Example

This program matches the SDK source linked above. For a published version,
check its Dart API for available arguments and outputs.

<!-- example:start -->
You can run this stack without cloud credentials.

~~~dart
import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_tls/index.dart' as pulumi_tls_index;

class TlsStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  TlsStack() {
    final privateKey = pulumi_tls_index.PrivateKey(
      'private-key',
      args: .new(algorithm: .input('ED25519')),
    );

    _outputProperties = [
      pulumi.OutputProperty(
        'publicKey',
        pulumi
            .output(privateKey.publicKeyOpenssh)
            .apply<Object?>((value) => value),
      ),
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => TlsStack());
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
  pulumi_tls:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/sdks/tls
      ref: master
dependency_overrides:
  pulumi:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/pulumi-dart
      ref: master
~~~
