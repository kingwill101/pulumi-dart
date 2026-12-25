import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_mysql_database_status/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMysqlDatabaseStatusDataStack extends pulumi.Stack {
  AppwriteMysqlDatabaseStatusDataStack() {
    final main = appwrite.getMysqlDatabaseStatusOutput(
      appwrite.GetMysqlDatabaseStatusArgs(databaseId: "main".output()),
    );

    registerOutputs(<String, Object?>{'health': main.apply((r) => r.health)});
  }
}
