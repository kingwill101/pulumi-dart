// ignore_for_file: avoid_relative_lib_imports
import 'package:pulumi/pulumi.dart' as pulumi;

import '../lib/stack.dart';

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => SimpleInvokeWithScalarReturnStack());
}
