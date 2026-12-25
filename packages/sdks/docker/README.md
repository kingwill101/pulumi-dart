# pulumi_docker

[![pub.dev](https://img.shields.io/pub/v/pulumi_docker.svg)](https://pub.dev/packages/pulumi_docker)
[![Dart source](https://img.shields.io/badge/Dart-source-0175C2)](https://github.com/kingwill101/pulumi-dart/tree/master/packages/sdks/docker)

A Pulumi package for interacting with Docker in Pulumi programs

[Stack example](https://github.com/kingwill101/pulumi-dart/blob/master/packages/sdks/docker/example/main.dart) · [Dart API](https://pub.dev/documentation/pulumi_docker/latest/) · [Pulumi Registry](https://www.pulumi.com/registry/packages/docker/) · [Upstream provider](https://github.com/pulumi/pulumi-docker)

## Installation

Start with the [Pulumi Dart quickstart](https://github.com/kingwill101/pulumi-dart#quickstart)
to install the CLI and Dart language host.

For the published SDK, run this in your Pulumi Dart project.

~~~sh
dart pub add pulumi pulumi_docker
~~~

## Example

This program matches the SDK source linked above. For a published version,
check its Dart API for available arguments and outputs.

<!-- example:start -->
Start Docker and copy example/Dockerfile to the project root. The image stays local.

~~~dart
import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_docker/index.dart' as pulumi_docker_index;

class DockerStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  DockerStack() {
    final demoImage = pulumi_docker_index.Image(
      'demo-image',
      args: .new(
        imageName: .input('username/image:local'),
        skipPush: .input(true),
        build: .input(
          pulumi_docker_index.DockerBuild(
            dockerfile: ('Dockerfile').input(),
            context: ('.').input(),
            platform: ('linux/amd64').input(),
          ),
        ),
      ),
    );

    _outputProperties = [
      pulumi.OutputProperty(
        'imageName',
        pulumi.output(demoImage.imageName).apply<Object?>((value) => value),
      ),
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => DockerStack());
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
  pulumi_docker:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/sdks/docker
      ref: master
dependency_overrides:
  pulumi:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/pulumi-dart
      ref: master
~~~
