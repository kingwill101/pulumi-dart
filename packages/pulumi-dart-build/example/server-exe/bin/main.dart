import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:dart_build_server_exe_example/stack.dart';

Future<void> main() async {
  await pulumi.Deployment.run(() => ServerExeStack());
}
