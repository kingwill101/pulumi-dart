import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_dart_cookbook_single_project_app/single_project_app_stack.dart';

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(SingleProjectAppStack.new);
}
