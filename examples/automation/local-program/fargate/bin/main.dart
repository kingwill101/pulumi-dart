import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:automation_local_program_fargate/stack.dart' as app;

Future<void> main() async {
  await pulumi.Deployment.run(() => app.HelloFargateStack());
}
