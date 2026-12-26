import 'package:pulumi/pulumi.dart' as pulumi;

import '../lib/stack.dart';

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() async {
    final stack = GeneratedStack();
    await stack.initialize();
  });
}
