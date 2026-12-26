import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:random_dart_cue/stack.dart' as app;

Future<void> main() async {
  await pulumi.Deployment.run(() => app.RandomCueStack());
}
