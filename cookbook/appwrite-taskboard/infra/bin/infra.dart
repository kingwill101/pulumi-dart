import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:appwrite_taskboard_infra/stack.dart';

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => AppwriteTaskboardStack());
}
