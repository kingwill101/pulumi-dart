import 'package:aws_dart_eks_hello_world/stack.dart' as app;
import 'package:pulumi/pulumi.dart' as pulumi;

Future<void> main() async {
  await pulumi.Deployment.run(() => app.EksHelloWorldStack());
}
