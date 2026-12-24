// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDiscoveryConfigTargetCloudSqlTargetFilterDatabaseResourceReference({
  /// Required. Name of a database within the instance.
  required final pulumi.Input<String> database,

  /// Required. Name of a database resource, for example, a table within the database.
  required final pulumi.Input<String> databaseResource,

  /// Required. The instance where this resource is located. For example: Cloud SQL instance ID.
  required final pulumi.Input<String> instance,

  /// Required. If within a project-level config, then this must match the config's project ID.
  required final pulumi.Input<String> projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': database,
      'databaseResource': databaseResource,
      'instance': instance,
      'projectId': projectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      databaseResource: pulumi.decodeInput(
        map['databaseResource'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
    );
  }
}
