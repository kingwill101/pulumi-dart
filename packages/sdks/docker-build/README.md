# pulumi_docker_build

[![pub.dev](https://img.shields.io/pub/v/pulumi_docker_build.svg)](https://pub.dev/packages/pulumi_docker_build)
[![Dart source](https://img.shields.io/badge/Dart-source-0175C2)](https://github.com/kingwill101/pulumi-dart/tree/master/packages/sdks/docker-build)

A Pulumi provider for building modern Docker images with buildx and BuildKit.

[Stack example](https://github.com/kingwill101/pulumi-dart/blob/master/packages/sdks/docker-build/example/main.dart) · [Dart API](https://pub.dev/documentation/pulumi_docker_build/latest/) · [Pulumi Registry](https://www.pulumi.com/registry/packages/docker-build/) · [Upstream provider](https://github.com/pulumi/pulumi-docker-build)

## Installation

Start with the [Pulumi Dart quickstart](https://github.com/kingwill101/pulumi-dart#quickstart)
to install the CLI and Dart language host.

For the published SDK, run this in your Pulumi Dart project.

~~~sh
dart pub add pulumi pulumi_docker_build
~~~

## Example

This program matches the SDK source linked above. For a published version,
check its Dart API for available arguments and outputs.

<!-- example:start -->
Start Docker with BuildKit enabled before building the image.

~~~dart
import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_docker_build/index.dart' as pulumi_docker_build_index;

class DockerBuildStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  DockerBuildStack() {
    final image = pulumi_docker_build_index.Image(
      'image',
      args: .new(
        tags: .input(<String>['alpine-local']),
        load: .input(true),
        push: .input(false),
        context: .input(
          pulumi_docker_build_index.BuildContext(location: ('.').input()),
        ),
        dockerfile: .input(
          pulumi_docker_build_index.Dockerfile(inline: ('FROM alpine').input()),
        ),
      ),
    );

    _outputProperties = [
      pulumi.OutputProperty(
        'imageRef',
        pulumi.output(image.ref).apply<Object?>((value) => value),
      ),
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => DockerBuildStack());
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
  pulumi_docker_build:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/sdks/docker-build
      ref: master
dependency_overrides:
  pulumi:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/pulumi-dart
      ref: master
~~~
