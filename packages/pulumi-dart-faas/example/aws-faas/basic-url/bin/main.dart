import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:aws_faas_basic_url/stack.dart' as app;

Future<void> main() async {
  await pulumi.Deployment.run(() => app.BasicUrlStack());
}
