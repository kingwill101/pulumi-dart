import 'package:pulumi/pulumi.dart';

import '../lib/stack.dart';

Future<void> main() async {
  await Deployment.runOrThrow(() => AppPlatformStack());
}

