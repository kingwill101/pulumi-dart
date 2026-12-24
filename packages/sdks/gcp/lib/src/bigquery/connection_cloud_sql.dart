// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_cloud_sql_credential.dart';

class const ConnectionCloudSql({
  /// Cloud SQL properties.
  /// Structure is documented below.
  required final pulumi.Input<ConnectionCloudSqlCredential> credential,

  /// Database name.
  required final pulumi.Input<String> database,

  /// Cloud SQL instance ID in the form project:location:instance.
  required final pulumi.Input<String> instanceId,

  /// (Output)
  /// When the connection is used in the context of an operation in BigQuery, this service account will serve as the identity being used for connecting to the CloudSQL instance specified in this connection.
  final pulumi.Input<String?>? serviceAccountId,

  /// Type of the Cloud SQL database.
  /// Possible values are: `DATABASE_TYPE_UNSPECIFIED`, `POSTGRES`, `MYSQL`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credential':
          pulumi.Input.mapInputValue<
            ConnectionCloudSqlCredential,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'database': database,
      'instanceId': instanceId,
      'serviceAccountId': ?serviceAccountId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credential: pulumi.decodeObjectInput(
        map['credential'],
        ConnectionCloudSqlCredential.fromMap,
      ),
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      serviceAccountId: pulumi.decodeOptionalInput(
        map['serviceAccountId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
