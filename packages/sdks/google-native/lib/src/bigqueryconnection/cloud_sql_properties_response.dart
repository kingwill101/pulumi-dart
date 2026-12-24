// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_sql_credential_response.dart';

/// Connection properties specific to the Cloud SQL.
class const CloudSqlPropertiesResponse({
  /// Input only. Cloud SQL credential.
  required final pulumi.Input<CloudSqlCredentialResponse> credential,

  /// Database name.
  required final pulumi.Input<String> database,

  /// Cloud SQL instance ID in the form `project:location:instance`.
  required final pulumi.Input<String> instanceId,

  /// The account ID of the service used for the purpose of this connection. When the connection is used in the context of an operation in BigQuery, this service account will serve as the identity being used for connecting to the CloudSQL instance specified in this connection.
  required final pulumi.Input<String> serviceAccountId,

  /// Type of the Cloud SQL database.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credential':
          pulumi.Input.mapInputValue<
            CloudSqlCredentialResponse,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'database': database,
      'instanceId': instanceId,
      'serviceAccountId': serviceAccountId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credential: pulumi.decodeObjectInput(
        map['credential'],
        CloudSqlCredentialResponse.fromMap,
      ),
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      serviceAccountId: pulumi.decodeInput(
        map['serviceAccountId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
