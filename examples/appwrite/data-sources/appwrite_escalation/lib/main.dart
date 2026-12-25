import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_escalation/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMonitorDataStack extends pulumi.Stack {
  AppwriteMonitorDataStack() {
    final onCall = appwrite.getEscalationOutput(
      appwrite.GetEscalationArgs(id: "on-call".output()),
    );

    final api = appwrite.Monitor(
      'api',
      args: appwrite.MonitorArgs(
        type: "http".output(),
        name: "API health".output(),
        url: "https://api.example.com/health".output(),
        escalationId: onCall.apply((r) => r.id),
      ),
    );

    registerOutputs(<String, Object?>{'apiId': api.monitorId});
  }
}
