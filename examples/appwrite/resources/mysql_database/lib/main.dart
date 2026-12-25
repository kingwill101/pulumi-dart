import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_mysql_database/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMysqlDatabaseStack extends pulumi.Stack {
  AppwriteMysqlDatabaseStack() {
    final main = appwrite.MysqlDatabase(
      'main',
      args: appwrite.MysqlDatabaseArgs(
        name: "main".output(),
        version: "8".output(),
        specification: "s-1vcpu-1gb".output(),
      ),
    );

    final production = appwrite.MysqlDatabase(
      'production',
      args: appwrite.MysqlDatabaseArgs(
        name: "production".output(),
        specification: "s-2vcpu-4gb".output(),
        replicas: 1.output(),
        syncMode: "sync".output(),
        pitr: true.output(),
        pitrRetentionDays: 14.output(),
        storageAutoscaling: true.output(),
        storageAutoscalingThresholdPercent: 80.output(),
        storageAutoscalingMaxGb: 200.output(),
        networkIpAllowlists: ["10.0.0.0/16"].output(),
        maintenanceWindowDay: "sun".output(),
        maintenanceWindowHourUtc: 4.output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.mysqlDatabaseId,
      'productionId': production.mysqlDatabaseId,
    });
  }
}
