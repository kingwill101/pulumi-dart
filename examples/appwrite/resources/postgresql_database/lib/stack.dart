import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_postgresql_database/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwritePostgresqlDatabaseStack extends pulumi.Stack {
  AppwritePostgresqlDatabaseStack() {
    final main = appwrite.PostgresqlDatabase(
      'main',
      args: appwrite.PostgresqlDatabaseArgs(
        name: "main".output(),
        version: "17".output(),
        specification: "s-1vcpu-1gb".output(),
      ),
    );

    final available = appwrite.getPostgresqlSpecificationsOutput(
      appwrite.GetPostgresqlSpecificationsArgs(),
    );

    final production = appwrite.PostgresqlDatabase(
      'production',
      args: appwrite.PostgresqlDatabaseArgs(
        name: "production".output(),
        version: "17".output(),
        specification: available.apply((r) async {
          for (final s in r.specifications!) {
            if (await s.enabled.toOutput().getValue()) {
              return s.slug.toOutput().getValue();
            }
          }
          throw StateError('No enabled PostgreSQL specification found.');
        }),
        replicas: 1.output(),
        syncMode: "sync".output(),
        pitr: true.output(),
        pitrRetentionDays: 14.output(),
        storageAutoscaling: true.output(),
        storageAutoscalingThresholdPercent: 80.output(),
        storageAutoscalingMaxGb: 100.output(),
        networkIpAllowlists: ["203.0.113.0/24", "10.0.0.0/16"].output(),
        maintenanceWindowDay: "sun".output(),
        maintenanceWindowHourUtc: 3.output(),
      ),
    );

    final development = appwrite.PostgresqlDatabase(
      'development',
      args: appwrite.PostgresqlDatabaseArgs(
        name: "development".output(),
        specification: "s-1vcpu-1gb".output(),
        idleTimeoutMinutes: 15.output(),
        status: "ready".output(),
      ),
    );

    final analytics = appwrite.PostgresqlDatabase(
      'analytics',
      args: appwrite.PostgresqlDatabaseArgs(
        name: "analytics".output(),
        specification: "s-1vcpu-1gb".output(),
        sqlApiEnabled: true.output(),
        sqlApiAllowedStatements: ["SELECT"].output(),
        sqlApiMaxRows: 1000.output(),
        sqlApiTimeoutSeconds: 30.output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.postgresqlDatabaseId,
      'productionId': production.postgresqlDatabaseId,
      'developmentId': development.postgresqlDatabaseId,
      'analyticsId': analytics.postgresqlDatabaseId,
    });
  }
}
