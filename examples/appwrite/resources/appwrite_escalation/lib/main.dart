import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_escalation/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteEscalationStack extends pulumi.Stack {
  AppwriteEscalationStack() {
    final config = pulumi.Config('appwrite');

    final onCall = appwrite.Escalation(
      'on_call',
      args: appwrite.EscalationArgs(
        name: "On call".output(),
        steps: pulumi.Output.all([
          {
            "roles": ["owner"],
          }.output(),
          {
            "delay": 900,
            "roles": ["developer"],
            "user_ids": [config.require('onCallUserId').output()],
          }.output(),
        ]).apply((values) => values),
        repeat: 1.output(),
      ),
    );

    registerOutputs(<String, Object?>{'onCallId': onCall.escalationId});
  }
}
