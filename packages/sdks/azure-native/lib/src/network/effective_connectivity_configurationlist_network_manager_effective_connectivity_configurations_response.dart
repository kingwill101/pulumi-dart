// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_grouplist_network_manager_effective_connectivity_configurations_response.dart';
import 'connectivity_group_item_response.dart';
import 'hub_response.dart';

/// The network manager effective connectivity configuration
class const EffectiveConnectivityConfigurationlistNetworkManagerEffectiveConnectivityConfigurationsResponse({
  /// Groups for configuration
  required final pulumi.Input<List<ConnectivityGroupItemResponse>>
  appliesToGroups,

  /// Effective configuration groups.
  final pulumi.Input<
    List<
      ConfigurationGrouplistNetworkManagerEffectiveConnectivityConfigurationsResponse
    >?
  >?
  configurationGroups,

  /// Connectivity topology type.
  required final pulumi.Input<String> connectivityTopology,

  /// Flag if need to remove current existing peerings.
  final pulumi.Input<String?>? deleteExistingPeering,

  /// A description of the connectivity configuration.
  final pulumi.Input<String?>? description,

  /// List of hubItems
  final pulumi.Input<List<HubResponse>?>? hubs,

  /// Connectivity configuration ID.
  final pulumi.Input<String?>? id,

  /// Flag if global mesh is supported.
  final pulumi.Input<String?>? isGlobal,

  /// The provisioning state of the connectivity configuration resource.
  required final pulumi.Input<String> provisioningState,

  /// Unique identifier for this resource.
  required final pulumi.Input<String> resourceGuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appliesToGroups':
          pulumi.Input.mapInputValue<
            List<ConnectivityGroupItemResponse>,
            List<Map<String, dynamic>>
          >(
            appliesToGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectivityGroupItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configurationGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ConfigurationGrouplistNetworkManagerEffectiveConnectivityConfigurationsResponse
            >,
            List<Map<String, dynamic>>
          >(
            configurationGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationGrouplistNetworkManagerEffectiveConnectivityConfigurationsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'connectivityTopology': connectivityTopology,
      'deleteExistingPeering': ?deleteExistingPeering,
      'description': ?description,
      'hubs':
          ?pulumi.Input.mapOptionalInputValue<
            List<HubResponse>,
            List<Map<String, dynamic>>
          >(
            hubs,
            (value) =>
                pulumi.Input.encodeList<HubResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'id': ?id,
      'isGlobal': ?isGlobal,
      'provisioningState': provisioningState,
      'resourceGuid': resourceGuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appliesToGroups: pulumi.decodeInput(
        map['appliesToGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectivityGroupItemResponse.fromMap,
        ),
      ),
      configurationGroups: pulumi.decodeOptionalInput(
        map['configurationGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ConfigurationGrouplistNetworkManagerEffectiveConnectivityConfigurationsResponse
              .fromMap,
        ),
      ),
      connectivityTopology: pulumi.decodeInput(
        map['connectivityTopology'],
        pulumi.decodeString,
      ),
      deleteExistingPeering: pulumi.decodeOptionalInput(
        map['deleteExistingPeering'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      hubs: pulumi.decodeOptionalInput(
        map['hubs'],
        (value) => pulumi.decodeObjectList(value, HubResponse.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      isGlobal: pulumi.decodeOptionalInput(
        map['isGlobal'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeInput(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
    );
  }
}
