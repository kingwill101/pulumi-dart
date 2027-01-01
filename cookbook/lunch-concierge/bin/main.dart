import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_dart_cookbook_lunch_concierge/lunch_concierge_stack.dart';

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(LunchConciergeStack.new);
}
