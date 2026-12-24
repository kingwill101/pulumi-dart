// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_failover_group_read_only_endpoint_response.dart';
import 'instance_failover_group_read_write_endpoint_response.dart';
import 'managed_instance_pair_info_response.dart';
import 'partner_region_info_response.dart';

/// Result data returned by getInstanceFailoverGroup.
class const GetInstanceFailoverGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource ID.
  final String? id,

  /// List of managed instance pairs in the failover group.
  final List<ManagedInstancePairInfoResponse>? managedInstancePairs,

  /// Resource name.
  final String? name,

  /// Partner region information for the failover group.
  final List<PartnerRegionInfoResponse>? partnerRegions,

  /// Read-only endpoint of the failover group instance.
  final InstanceFailoverGroupReadOnlyEndpointResponse? readOnlyEndpoint,

  /// Read-write endpoint of the failover group instance.
  final InstanceFailoverGroupReadWriteEndpointResponse? readWriteEndpoint,

  /// Local replication role of the failover group instance.
  final String? replicationRole,

  /// Replication state of the failover group instance.
  final String? replicationState,

  /// Type of the geo-secondary instance. Set 'Standby' if the instance is used as a DR option only.
  final String? secondaryType,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'managedInstancePairs': ?switch (managedInstancePairs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ManagedInstancePairInfoResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'partnerRegions': ?switch (partnerRegions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PartnerRegionInfoResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'readOnlyEndpoint': ?readOnlyEndpoint?.toMap(),
      'readWriteEndpoint': ?readWriteEndpoint?.toMap(),
      'replicationRole': ?replicationRole,
      'replicationState': ?replicationState,
      'secondaryType': ?secondaryType,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      managedInstancePairs: pulumi.decodeOptional(
        map['managedInstancePairs'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedInstancePairInfoResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partnerRegions: pulumi.decodeOptional(
        map['partnerRegions'],
        (value) =>
            pulumi.decodeObjectList(value, PartnerRegionInfoResponse.fromMap),
      ),
      readOnlyEndpoint: pulumi.decodeNullableObject(
        map['readOnlyEndpoint'],
        InstanceFailoverGroupReadOnlyEndpointResponse.fromMap,
      ),
      readWriteEndpoint: pulumi.decodeNullableObject(
        map['readWriteEndpoint'],
        InstanceFailoverGroupReadWriteEndpointResponse.fromMap,
      ),
      replicationRole: pulumi.decodeOptional(
        map['replicationRole'],
        pulumi.decodeString,
      ),
      replicationState: pulumi.decodeOptional(
        map['replicationState'],
        pulumi.decodeString,
      ),
      secondaryType: pulumi.decodeOptional(
        map['secondaryType'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
