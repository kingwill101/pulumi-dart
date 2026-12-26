import 'package:pulumi/pulumi.dart' as pulumi;

import '../lib/stack.dart' as app;

Future<void> main() async {
  await pulumi.Deployment.run(() => app.ExampleStack());
}
