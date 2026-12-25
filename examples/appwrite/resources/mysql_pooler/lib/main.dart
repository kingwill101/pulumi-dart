import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_mysql_pooler/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMysqlPoolerStack extends pulumi.Stack {
  AppwriteMysqlPoolerStack() {
    final main = appwrite.MysqlDatabase(
      'main',
      args: appwrite.MysqlDatabaseArgs(
        name: "main".output(),
        specification: "s-2vcpu-4gb".output(),
      ),
    );

    final mainMysqlPooler = appwrite.MysqlPooler(
      'main',
      args: appwrite.MysqlPoolerArgs(
        databaseId: main.mysqlDatabaseId,
        mode: "transaction".output(),
        maxConnections: 200.output(),
        defaultPoolSize: 25.output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.mysqlDatabaseId,
      'mainMysqlPoolerId': mainMysqlPooler.projectId,
    });
  }
}
