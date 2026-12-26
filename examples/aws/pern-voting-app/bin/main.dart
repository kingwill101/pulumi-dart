import 'package:aws_dart_pern_voting_app/stack.dart' as app;
import 'package:pulumi/pulumi.dart' as pulumi;

Future<void> main() async {
  await pulumi.Deployment.run(() => app.PernVotingAppStack());
}
