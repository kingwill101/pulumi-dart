// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_availability_group_replica_resource_properties.dart';

/// A list of Availability Group Replicas.
class const SqlServerAvailabilityGroupResourcePropertiesReplicas({
  /// Array of Availability Group Replicas.
  final pulumi.Input<List<SqlAvailabilityGroupReplicaResourceProperties>?>?
  value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value':
          ?pulumi.Input.mapOptionalInputValue<
            List<SqlAvailabilityGroupReplicaResourceProperties>,
            List<Map<String, dynamic>>
          >(
            value,
            (value) =>
                pulumi.Input.encodeList<
                  SqlAvailabilityGroupReplicaResourceProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptionalInput(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          SqlAvailabilityGroupReplicaResourceProperties.fromMap,
        ),
      ),
    );
  }
}
