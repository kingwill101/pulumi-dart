import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_mysql_backups/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMysqlBackupsDataStack extends pulumi.Stack {
  AppwriteMysqlBackupsDataStack() {
    final main = appwrite.getMysqlBackupsOutput(
      appwrite.GetMysqlBackupsArgs(
        databaseId: "main".output(),
        queries: [
          "equal(\"status\", \"completed\")",
          "orderDesc(\"\$createdAt\")",
        ].output(),
      ),
    );

    registerOutputs(<String, Object?>{'backups': main.apply((r) => r.backups)});
  }
}
