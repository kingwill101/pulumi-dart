// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distributed_availability_group_database_response.dart';

/// Result data returned by getDistributedAvailabilityGroup.
class const GetDistributedAvailabilityGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Databases in the distributed availability group
  final List<DistributedAvailabilityGroupDatabaseResponse>? databases,

  /// ID of the distributed availability group
  final String? distributedAvailabilityGroupId,

  /// Name of the distributed availability group
  final String? distributedAvailabilityGroupName,

  /// The link failover mode - can be Manual if intended to be used for two-way failover with a supported SQL Server, or None for one-way failover to Azure.
  final String? failoverMode,

  /// Resource ID.
  final String? id,

  /// Managed instance side availability group name
  final String? instanceAvailabilityGroupName,

  /// Managed instance side link role
  final String? instanceLinkRole,

  /// Resource name.
  final String? name,

  /// SQL server side availability group name
  final String? partnerAvailabilityGroupName,

  /// SQL server side endpoint - IP or DNS resolvable name
  final String? partnerEndpoint,

  /// SQL server side link role
  final String? partnerLinkRole,

  /// Replication mode of the link
  final String? replicationMode,

  /// Database seeding mode – can be Automatic (default), or Manual for supported scenarios.
  final String? seedingMode,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'databases': ?switch (databases) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DistributedAvailabilityGroupDatabaseResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'distributedAvailabilityGroupId': ?distributedAvailabilityGroupId,
      'distributedAvailabilityGroupName': ?distributedAvailabilityGroupName,
      'failoverMode': ?failoverMode,
      'id': ?id,
      'instanceAvailabilityGroupName': ?instanceAvailabilityGroupName,
      'instanceLinkRole': ?instanceLinkRole,
      'name': ?name,
      'partnerAvailabilityGroupName': ?partnerAvailabilityGroupName,
      'partnerEndpoint': ?partnerEndpoint,
      'partnerLinkRole': ?partnerLinkRole,
      'replicationMode': ?replicationMode,
      'seedingMode': ?seedingMode,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      databases: pulumi.decodeOptional(
        map['databases'],
        (value) => pulumi.decodeObjectList(
          value,
          DistributedAvailabilityGroupDatabaseResponse.fromMap,
        ),
      ),
      distributedAvailabilityGroupId: pulumi.decodeOptional(
        map['distributedAvailabilityGroupId'],
        pulumi.decodeString,
      ),
      distributedAvailabilityGroupName: pulumi.decodeOptional(
        map['distributedAvailabilityGroupName'],
        pulumi.decodeString,
      ),
      failoverMode: pulumi.decodeOptional(
        map['failoverMode'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceAvailabilityGroupName: pulumi.decodeOptional(
        map['instanceAvailabilityGroupName'],
        pulumi.decodeString,
      ),
      instanceLinkRole: pulumi.decodeOptional(
        map['instanceLinkRole'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partnerAvailabilityGroupName: pulumi.decodeOptional(
        map['partnerAvailabilityGroupName'],
        pulumi.decodeString,
      ),
      partnerEndpoint: pulumi.decodeOptional(
        map['partnerEndpoint'],
        pulumi.decodeString,
      ),
      partnerLinkRole: pulumi.decodeOptional(
        map['partnerLinkRole'],
        pulumi.decodeString,
      ),
      replicationMode: pulumi.decodeOptional(
        map['replicationMode'],
        pulumi.decodeString,
      ),
      seedingMode: pulumi.decodeOptional(
        map['seedingMode'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
