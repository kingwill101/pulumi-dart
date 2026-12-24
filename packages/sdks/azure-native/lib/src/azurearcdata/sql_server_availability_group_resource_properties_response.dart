// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'availability_group_info_response.dart';
import 'sql_server_availability_group_resource_properties_response_databases.dart';
import 'sql_server_availability_group_resource_properties_response_replicas.dart';

/// The properties of Arc Sql Server availability group resource
class const SqlServerAvailabilityGroupResourcePropertiesResponse({
  /// ID GUID of the availability group.
  required final pulumi.Input<String> availabilityGroupId,

  /// Timestamp for when the data was collected from the client machine.
  required final pulumi.Input<String> collectionTimestamp,

  /// A list of Availability Group Database Replicas.
  final pulumi.Input<
    SqlServerAvailabilityGroupResourcePropertiesResponseDatabases?
  >?
  databases,

  /// Availability Group Info
  final pulumi.Input<AvailabilityGroupInfoResponse?>? info,

  /// the SQL Server Instance name.
  required final pulumi.Input<String> instanceName,

  /// The provisioning state of the Arc-enabled SQL Server availability group resource.
  required final pulumi.Input<String> provisioningState,

  /// A list of Availability Group Replicas.
  final pulumi.Input<
    SqlServerAvailabilityGroupResourcePropertiesResponseReplicas?
  >?
  replicas,

  /// the SQL server name.
  required final pulumi.Input<String> serverName,

  /// The unique ID of the hybrid machine that this resource belongs to.
  required final pulumi.Input<String> vmId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityGroupId': availabilityGroupId,
      'collectionTimestamp': collectionTimestamp,
      'databases':
          ?pulumi.Input.mapOptionalInputValue<
            SqlServerAvailabilityGroupResourcePropertiesResponseDatabases,
            Map<String, dynamic>
          >(databases, (value) => value.toMap()),
      'info':
          ?pulumi.Input.mapOptionalInputValue<
            AvailabilityGroupInfoResponse,
            Map<String, dynamic>
          >(info, (value) => value.toMap()),
      'instanceName': instanceName,
      'provisioningState': provisioningState,
      'replicas':
          ?pulumi.Input.mapOptionalInputValue<
            SqlServerAvailabilityGroupResourcePropertiesResponseReplicas,
            Map<String, dynamic>
          >(replicas, (value) => value.toMap()),
      'serverName': serverName,
      'vmId': vmId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityGroupId: pulumi.decodeInput(
        map['availabilityGroupId'],
        pulumi.decodeString,
      ),
      collectionTimestamp: pulumi.decodeInput(
        map['collectionTimestamp'],
        pulumi.decodeString,
      ),
      databases: pulumi.decodeOptionalObjectInput(
        map['databases'],
        SqlServerAvailabilityGroupResourcePropertiesResponseDatabases.fromMap,
      ),
      info: pulumi.decodeOptionalObjectInput(
        map['info'],
        AvailabilityGroupInfoResponse.fromMap,
      ),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      replicas: pulumi.decodeOptionalObjectInput(
        map['replicas'],
        SqlServerAvailabilityGroupResourcePropertiesResponseReplicas.fromMap,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      vmId: pulumi.decodeInput(map['vmId'], pulumi.decodeString),
    );
  }
}
