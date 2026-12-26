import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:aws_dart_fargate/stack.dart' as app;

Future<void> main() async {
  await pulumi.Deployment.run(() => app.FargateStack());
}
