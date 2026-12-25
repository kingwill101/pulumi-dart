import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_mysql_databases/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMysqlDatabasesDataStack extends pulumi.Stack {
  AppwriteMysqlDatabasesDataStack() {
    final all = appwrite.getMysqlDatabasesOutput(
      appwrite.GetMysqlDatabasesArgs(),
    );

    final ready = appwrite.getMysqlDatabasesOutput(
      appwrite.GetMysqlDatabasesArgs(
        queries: ["equal(\"status\", \"ready\")"].output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'databases': all.apply((r) => r.databases),
      'readyDatabases': ready.apply((r) => r.databases),
    });
  }
}
