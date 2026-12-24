// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specification for the BigQuery connection to a Cloud SQL instance.
class const GoogleCloudDatacatalogV1CloudSqlBigQueryConnectionSpecResponse({
  /// Database name.
  required final pulumi.Input<String> database,

  /// Cloud SQL instance ID in the format of `project:location:instance`.
  required final pulumi.Input<String> instanceId,

  /// Type of the Cloud SQL database.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': database,
      'instanceId': instanceId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
