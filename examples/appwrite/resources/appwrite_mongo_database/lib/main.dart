import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_mongo_database/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMongoDatabaseStack extends pulumi.Stack {
  AppwriteMongoDatabaseStack() {
    final main = appwrite.MongoDatabase(
      'main',
      args: appwrite.MongoDatabaseArgs(
        name: "main".output(),
        specification: "s-1vcpu-1gb".output(),
      ),
    );

    final production = appwrite.MongoDatabase(
      'production',
      args: appwrite.MongoDatabaseArgs(
        name: "production".output(),
        specification: "s-2vcpu-4gb".output(),
        replicas: 2.output(),
        syncMode: "quorum".output(),
        pitr: true.output(),
        pitrRetentionDays: 30.output(),
        storageAutoscaling: true.output(),
        storageAutoscalingThresholdPercent: 75.output(),
        storageAutoscalingMaxGb: 500.output(),
        maintenanceWindowDay: "sat".output(),
        maintenanceWindowHourUtc: 2.output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.mongoDatabaseId,
      'productionId': production.mongoDatabaseId,
    });
  }
}
