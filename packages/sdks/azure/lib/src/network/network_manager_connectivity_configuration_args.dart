// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_manager_connectivity_configuration_applies_to_group.dart';
import 'network_manager_connectivity_configuration_hub.dart';

/// {@template pulumi_network_network_manager_connectivity_configuration_network_manager_connectivity_configuration_args_doc}
/// The set of arguments for NetworkManagerConnectivityConfiguration.
/// {@endtemplate}
/// {@macro pulumi_network_network_manager_connectivity_configuration_network_manager_connectivity_configuration_args_doc}
class const NetworkManagerConnectivityConfigurationArgs({
  /// One or more `appliesToGroup` blocks as defined below.
  required final pulumi.Input<
    List<NetworkManagerConnectivityConfigurationAppliesToGroup>
  >
  appliesToGroups,

  /// Whether connected group address overlap is enabled. Defaults to `true`.
  ///
  /// &gt; **Note:** Changing `connectedGroupAddressOverlapEnabled` from `true` to `false` forces a new Network Manager Connectivity Configuration to be created because the Azure API does not support this modification.
  final pulumi.Input<bool?>? connectedGroupAddressOverlapEnabled,

  /// Specifies the scale of private endpoints allowed in the connected group. Possible values are `Standard` and `HighScale`. Defaults to `Standard`.
  final pulumi.Input<String?>? connectedGroupPrivateEndpointsScale,

  /// Specifies the connectivity topology type. Possible values are `HubAndSpoke` and `Mesh`.
  required final pulumi.Input<String> connectivityTopology,

  /// Indicates whether to remove current existing Virtual Network Peering in the Connectivity Configuration affected scope. Possible values are `true` and `false`.
  final pulumi.Input<bool?>? deleteExistingPeeringEnabled,

  /// A description of the Connectivity Configuration.
  final pulumi.Input<String?>? description,

  /// Indicates whether to global mesh is supported. Possible values are `true` and `false`.
  final pulumi.Input<bool?>? globalMeshEnabled,

  /// A `hub` block as defined below.
  final pulumi.Input<NetworkManagerConnectivityConfigurationHub?>? hub,

  /// Specifies the name which should be used for this Network Manager Connectivity Configuration. Changing this forces a new Network Manager Connectivity Configuration to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the ID of the Network Manager. Changing this forces a new Network Manager Connectivity Configuration to be created.
  required final pulumi.Input<String> networkManagerId,

  /// Whether peering enforcement is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? peeringEnforcementEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appliesToGroups':
          pulumi.Input.mapInputValue<
            List<NetworkManagerConnectivityConfigurationAppliesToGroup>,
            List<Map<String, dynamic>>
          >(
            appliesToGroups,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkManagerConnectivityConfigurationAppliesToGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'connectedGroupAddressOverlapEnabled':
          ?connectedGroupAddressOverlapEnabled,
      'connectedGroupPrivateEndpointsScale':
          ?connectedGroupPrivateEndpointsScale,
      'connectivityTopology': connectivityTopology,
      'deleteExistingPeeringEnabled': ?deleteExistingPeeringEnabled,
      'description': ?description,
      'globalMeshEnabled': ?globalMeshEnabled,
      'hub':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkManagerConnectivityConfigurationHub,
            Map<String, dynamic>
          >(hub, (value) => value.toMap()),
      'name': ?name,
      'networkManagerId': networkManagerId,
      'peeringEnforcementEnabled': ?peeringEnforcementEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appliesToGroups: pulumi.decodeInput(
        map['appliesToGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkManagerConnectivityConfigurationAppliesToGroup.fromMap,
        ),
      ),
      connectedGroupAddressOverlapEnabled: pulumi.decodeOptionalInput(
        map['connectedGroupAddressOverlapEnabled'],
        pulumi.decodeBool,
      ),
      connectedGroupPrivateEndpointsScale: pulumi.decodeOptionalInput(
        map['connectedGroupPrivateEndpointsScale'],
        pulumi.decodeString,
      ),
      connectivityTopology: pulumi.decodeInput(
        map['connectivityTopology'],
        pulumi.decodeString,
      ),
      deleteExistingPeeringEnabled: pulumi.decodeOptionalInput(
        map['deleteExistingPeeringEnabled'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      globalMeshEnabled: pulumi.decodeOptionalInput(
        map['globalMeshEnabled'],
        pulumi.decodeBool,
      ),
      hub: pulumi.decodeOptionalObjectInput(
        map['hub'],
        NetworkManagerConnectivityConfigurationHub.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkManagerId: pulumi.decodeInput(
        map['networkManagerId'],
        pulumi.decodeString,
      ),
      peeringEnforcementEnabled: pulumi.decodeOptionalInput(
        map['peeringEnforcementEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
