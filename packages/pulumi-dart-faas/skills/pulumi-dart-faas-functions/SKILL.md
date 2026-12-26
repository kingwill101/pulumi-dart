---
name: pulumi-dart-faas-functions
description: Use when configuring pulumi_dart_faas for AWS Lambda or GCP Cloud Run, choosing image or archive sources, or changing invocation access.
---

# Deploy Dart functions with Pulumi

Choose one `DartFunctionSource` per function. For an image build, check
the Dockerfile and build context. This Lambda example expects `./app`
and leaves the function URL disabled.

```dart
import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_dart_faas/pulumi_dart_faas.dart' as faas;

class AppStack extends pulumi.Stack {
  AppStack() {
    final app = faas.AwsLambdaDartFunction(
      'hello',
      args: .new(
        source: .image(context: .fromValue('./app')),
        http: const .new(enabled: false),
      ),
    );
    registerOutputs({'functionArn': app.functionArn});
  }
}

Future<void> main() => pulumi.Deployment.runOrThrow(AppStack.new);
```

- For Lambda ZIPs already in AWS S3, use `DartFunctionSource.awsS3`.
  For a Pulumi archive use `DartFunctionSource.archive` and pass the
  build's archive output directly. Keep signed download URLs secret.
- For `GcpCloudRunDartFunction`, use an image or supply `baseImageUri`
  with an archive. The AWS S3 source is Lambda-specific.
- Set `GcpDartFunctionArgs.allowUnauthenticated` explicitly to match
  the intended audience. It defaults to true. Inspect IAM changes and
  invocation permissions in the preview before deployment.
