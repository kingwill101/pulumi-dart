// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'availability_group_info.dart';
import 'sql_server_availability_group_resource_properties_databases.dart';
import 'sql_server_availability_group_resource_properties_replicas.dart';

/// The properties of Arc Sql Server availability group resource
class const SqlServerAvailabilityGroupResourceProperties({
  /// A list of Availability Group Database Replicas.
  final pulumi.Input<SqlServerAvailabilityGroupResourcePropertiesDatabases?>?
  databases,

  /// Availability Group Info
  final pulumi.Input<AvailabilityGroupInfo?>? info,

  /// A list of Availability Group Replicas.
  final pulumi.Input<SqlServerAvailabilityGroupResourcePropertiesReplicas?>?
  replicas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databases':
          ?pulumi.Input.mapOptionalInputValue<
            SqlServerAvailabilityGroupResourcePropertiesDatabases,
            Map<String, dynamic>
          >(databases, (value) => value.toMap()),
      'info':
          ?pulumi.Input.mapOptionalInputValue<
            AvailabilityGroupInfo,
            Map<String, dynamic>
          >(info, (value) => value.toMap()),
      'replicas':
          ?pulumi.Input.mapOptionalInputValue<
            SqlServerAvailabilityGroupResourcePropertiesReplicas,
            Map<String, dynamic>
          >(replicas, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databases: pulumi.decodeOptionalObjectInput(
        map['databases'],
        SqlServerAvailabilityGroupResourcePropertiesDatabases.fromMap,
      ),
      info: pulumi.decodeOptionalObjectInput(
        map['info'],
        AvailabilityGroupInfo.fromMap,
      ),
      replicas: pulumi.decodeOptionalObjectInput(
        map['replicas'],
        SqlServerAvailabilityGroupResourcePropertiesReplicas.fromMap,
      ),
    );
  }
}
