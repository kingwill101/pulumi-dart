---
name: pulumi-aws-app-platform-web-services
description: Use when creating or changing an AwsDartWebService with pulumi_aws_app_platform, including Fargate networking, load balancing, scaling, and TLS.
---

# Configure an ECS web service in Dart

Check the AWS region, Docker build context, and the container's listening
port. This example expects a Dockerfile under `./app` and a server bound
to all interfaces on port 8080.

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

- To reuse a VPC, supply both `vpcId` and `publicSubnetIds` in
  `AwsAppNetworkArgs`. Check the selected subnets span the availability
  zones required by the load balancer.
- When enabling `AwsAppTlsArgs.autoProvisionCertificate`, supply
  `AwsAppDomainArgs` and verify the intended Route 53 zone.
- Inspect the preview for new networking, ECR, load balancer, and ECS
  resources. Confirm the desired task count and scaling limits fit the
  workload. For unhealthy targets, check the container port and task logs
  before changing ingress rules.
