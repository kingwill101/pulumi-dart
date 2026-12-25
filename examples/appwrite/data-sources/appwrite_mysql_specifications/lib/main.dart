import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_mysql_specifications/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMysqlSpecificationsDataStack extends pulumi.Stack {
  AppwriteMysqlSpecificationsDataStack() {
    final available = appwrite.getMysqlSpecificationsOutput(
      appwrite.GetMysqlSpecificationsArgs(),
    );

    registerOutputs(<String, Object?>{
      'specifications': available.apply((r) => r.specifications),
    });
  }
}
