import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_mysql_database/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMysqlDatabaseDataStack extends pulumi.Stack {
  AppwriteMysqlDatabaseDataStack() {
    final main = appwrite.getMysqlDatabaseOutput(
      appwrite.GetMysqlDatabaseArgs(id: "main".output()),
    );

    registerOutputs(<String, Object?>{
      'database_host': main.apply((r) => r.hostname),
    });
  }
}
