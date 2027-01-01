import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_dart_cookbook_remote_backend/remote_backend_stack.dart';

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(RemoteBackendStack.new);
}
