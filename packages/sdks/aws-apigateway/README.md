# pulumi_aws_apigateway

[![pub.dev](https://img.shields.io/pub/v/pulumi_aws_apigateway.svg)](https://pub.dev/packages/pulumi_aws_apigateway)
[![Dart source](https://img.shields.io/badge/Dart-source-0175C2)](https://github.com/kingwill101/pulumi-dart/tree/master/packages/sdks/aws-apigateway)

Pulumi Amazon Web Services (AWS) API Gateway Components.

[Stack example](https://github.com/kingwill101/pulumi-dart/blob/master/packages/sdks/aws-apigateway/example/main.dart) · [Dart API](https://pub.dev/documentation/pulumi_aws_apigateway/latest/) · [Pulumi Registry](https://www.pulumi.com/registry/packages/aws-apigateway/) · [Upstream provider](https://github.com/pulumi/pulumi-aws-apigateway)

## Installation

Start with the [Pulumi Dart quickstart](https://github.com/kingwill101/pulumi-dart#quickstart)
to install the CLI and Dart language host.

For the published SDK, run this in your Pulumi Dart project.

~~~sh
dart pub add pulumi pulumi_aws_apigateway
~~~

## Example

This program matches the SDK source linked above. For a published version,
check its Dart API for available arguments and outputs.

<!-- example:start -->
Also add [pulumi_aws](https://pub.dev/packages/pulumi_aws) for the AWS resource imports.

~~~dart
import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_aws/apigateway.dart' as pulumi_aws_apigateway;
import 'package:pulumi_aws_apigateway/index.dart'
    as pulumi_aws_apigateway_index;

class AwsApigatewayStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  AwsApigatewayStack() {
    pulumi.ResourceReferenceRegistry.register(
      'aws:apigateway/deployment:Deployment',
      (urn) => pulumi_aws_apigateway.DeploymentType.reference(urn),
    );
    pulumi.ResourceReferenceRegistry.register(
      'aws:apigateway/restApi:RestApi',
      (urn) => pulumi_aws_apigateway.RestApi.reference(urn),
    );
    pulumi.ResourceReferenceRegistry.register(
      'aws:apigateway/restApiPolicy:RestApiPolicy',
      (urn) => pulumi_aws_apigateway.RestApiPolicy.reference(urn),
    );
    pulumi.ResourceReferenceRegistry.register(
      'aws:apigateway/stage:Stage',
      (urn) => pulumi_aws_apigateway.Stage.reference(urn),
    );
    final api = pulumi_aws_apigateway_index.RestAPI(
      'api',
      args: .new(
        description: .input('API generated from a Pulumi Dart program'),
      ),
    );

    _outputProperties = [
      pulumi.OutputProperty(
        'url',
        pulumi.output(api.url).apply<Object?>((value) => value),
      ),
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => AwsApigatewayStack());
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
  pulumi_aws_apigateway:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/sdks/aws-apigateway
      ref: master
dependency_overrides:
  pulumi:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/pulumi-dart
      ref: master
~~~
