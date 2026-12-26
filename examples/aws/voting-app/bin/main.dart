import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:aws_dart_voting_app/stack.dart' as app;

Future<void> main() async {
  await pulumi.Deployment.run(() => app.VotingAppStack());
}
