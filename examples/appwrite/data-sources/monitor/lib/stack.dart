import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_monitor/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMonitorDataStack extends pulumi.Stack {
  AppwriteMonitorDataStack() {
    final api = appwrite.getMonitorOutput(
      appwrite.GetMonitorArgs(id: "api-health".output()),
    );

    registerOutputs(<String, Object?>{
      'api_monitor_status': api.apply((r) => r.status),
    });
  }
}
