// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_manager_connectivity_configuration_applies_to_group.dart';
import 'get_network_manager_connectivity_configuration_hub.dart';

/// Result data returned by getNetworkManagerConnectivityConfiguration.
class const GetNetworkManagerConnectivityConfigurationResult({
  /// An `appliesToGroup` block as defined below.
  final List<GetNetworkManagerConnectivityConfigurationAppliesToGroup>?
  appliesToGroups,

  /// Whether connected group address overlap is enabled.
  final bool? connectedGroupAddressOverlapEnabled,

  /// The scale of private endpoints allowed in the connected group.
  final String? connectedGroupPrivateEndpointsScale,

  /// The connectivity topology type.
  final String? connectivityTopology,

  /// Whether to current existing Virtual Network Peering in the Connectivity Configuration affected scope.
  final bool? deleteExistingPeeringEnabled,

  /// The description of the Connectivity Configuration.
  final String? description,

  /// Whether global mesh is supported.
  final bool? globalMeshEnabled,

  /// A `hub` block as defined below.
  final List<GetNetworkManagerConnectivityConfigurationHub>? hubs,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? networkManagerId,

  /// Whether peering enforcement is enabled.
  final bool? peeringEnforcementEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appliesToGroups': ?switch (appliesToGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkManagerConnectivityConfigurationAppliesToGroup,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'connectedGroupAddressOverlapEnabled':
          ?connectedGroupAddressOverlapEnabled,
      'connectedGroupPrivateEndpointsScale':
          ?connectedGroupPrivateEndpointsScale,
      'connectivityTopology': ?connectivityTopology,
      'deleteExistingPeeringEnabled': ?deleteExistingPeeringEnabled,
      'description': ?description,
      'globalMeshEnabled': ?globalMeshEnabled,
      'hubs': ?switch (hubs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkManagerConnectivityConfigurationHub,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'networkManagerId': ?networkManagerId,
      'peeringEnforcementEnabled': ?peeringEnforcementEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appliesToGroups: pulumi.decodeOptional(
        map['appliesToGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkManagerConnectivityConfigurationAppliesToGroup.fromMap,
        ),
      ),
      connectedGroupAddressOverlapEnabled: pulumi.decodeOptional(
        map['connectedGroupAddressOverlapEnabled'],
        pulumi.decodeBool,
      ),
      connectedGroupPrivateEndpointsScale: pulumi.decodeOptional(
        map['connectedGroupPrivateEndpointsScale'],
        pulumi.decodeString,
      ),
      connectivityTopology: pulumi.decodeOptional(
        map['connectivityTopology'],
        pulumi.decodeString,
      ),
      deleteExistingPeeringEnabled: pulumi.decodeOptional(
        map['deleteExistingPeeringEnabled'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      globalMeshEnabled: pulumi.decodeOptional(
        map['globalMeshEnabled'],
        pulumi.decodeBool,
      ),
      hubs: pulumi.decodeOptional(
        map['hubs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkManagerConnectivityConfigurationHub.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkManagerId: pulumi.decodeOptional(
        map['networkManagerId'],
        pulumi.decodeString,
      ),
      peeringEnforcementEnabled: pulumi.decodeOptional(
        map['peeringEnforcementEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
