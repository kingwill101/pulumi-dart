import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:serverless_raw/stack.dart' as app;

Future<void> main() async {
  await pulumi.Deployment.run(() => app.ServerlessRawStack());
}
