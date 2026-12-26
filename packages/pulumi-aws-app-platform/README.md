# pulumi_aws_app_platform

[![pub.dev](https://img.shields.io/pub/v/pulumi_aws_app_platform.svg)](https://pub.dev/packages/pulumi_aws_app_platform)
[![Dart source](https://img.shields.io/badge/Dart-source-0175C2)](https://github.com/kingwill101/pulumi-dart/tree/master/packages/pulumi-aws-app-platform)

[Dart API](https://pub.dev/documentation/pulumi_aws_app_platform/latest/) · [Pulumi Dart quickstart](https://github.com/kingwill101/pulumi-dart#quickstart)

Opinionated AWS-first app platform components for Dart Pulumi programs.

## Agent skill

With `pulumi_aws_app_platform` as a direct dependency, install the
[pulumi-aws-app-platform-web-services skill](skills/pulumi-aws-app-platform-web-services/SKILL.md) from your project directory.

```bash
dart run skills@ get -p pulumi_aws_app_platform
```

## What it provides

- `AwsDartWebService`: deploy a containerized web service on ECS/Fargate
- ECR image build/push
- ALB ingress
- optional Route53 + ACM TLS
- cost-aware defaults with scalable settings

## Quick use

Start with the [ECS project template](https://github.com/kingwill101/pulumi-dart/tree/master/templates/dart-aws-app-platform)
for a complete app and Dockerfile. Configure AWS credentials and a region.
The service and load balancer can incur charges.

```sh
dart pub add pulumi pulumi_aws_app_platform
```

```dart
import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_aws_app_platform/pulumi_aws_app_platform.dart' as app_platform;

class AppStack extends pulumi.Stack {
  AppStack() {
    final service = app_platform.AwsDartWebService(
      'app',
      args: .new(
        sourcePath: .fromValue('./app'),
        port: .fromValue(8080),
      ),
    );

    registerOutputs({'url': service.url});
  }
}

Future<void> main() => pulumi.Deployment.runOrThrow(AppStack.new);
```

## Default service settings

- desired count: `1`
- task CPU: `256`
- task memory: `512`
- autoscaling min/max: `1`/`2`
- CPU target utilization: `65%`
- default VPC strategy: public subnets and `NAT=None`

