import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:awsx_dart_cloudtrail_nodejs/stack.dart' as app;

Future<void> main() async {
  await pulumi.Deployment.run(() => app.CloudtrailNodejsStack());
}
