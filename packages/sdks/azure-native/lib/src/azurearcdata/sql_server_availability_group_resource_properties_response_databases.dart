// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_availability_group_database_replica_resource_properties_response.dart';

/// A list of Availability Group Database Replicas.
class const SqlServerAvailabilityGroupResourcePropertiesResponseDatabases({
  /// Link to retrieve next page of results.
  required final pulumi.Input<String> nextLink,

  /// Array of Availability Group Database Replicas.
  final pulumi.Input<
    List<SqlAvailabilityGroupDatabaseReplicaResourcePropertiesResponse>?
  >?
  value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': nextLink,
      'value':
          ?pulumi.Input.mapOptionalInputValue<
            List<SqlAvailabilityGroupDatabaseReplicaResourcePropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            value,
            (value) =>
                pulumi.Input.encodeList<
                  SqlAvailabilityGroupDatabaseReplicaResourcePropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeInput(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          SqlAvailabilityGroupDatabaseReplicaResourcePropertiesResponse.fromMap,
        ),
      ),
    );
  }
}
