// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_sql_credential.dart';
import 'cloud_sql_properties_type.dart';

/// Connection properties specific to the Cloud SQL.
class const CloudSqlProperties({
  /// Input only. Cloud SQL credential.
  final pulumi.Input<CloudSqlCredential?>? credential,

  /// Database name.
  final pulumi.Input<String?>? database,

  /// Cloud SQL instance ID in the form `project:location:instance`.
  final pulumi.Input<String?>? instanceId,

  /// Type of the Cloud SQL database.
  final pulumi.Input<CloudSqlPropertiesType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            CloudSqlCredential,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'database': ?database,
      'instanceId': ?instanceId,
      'type':
          ?pulumi.Input.mapOptionalInputValue<CloudSqlPropertiesType, String>(
            type,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        CloudSqlCredential.fromMap,
      ),
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        CloudSqlPropertiesType.fromValue,
      ),
    );
  }
}
