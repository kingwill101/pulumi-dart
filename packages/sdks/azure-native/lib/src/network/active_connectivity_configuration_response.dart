// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_group_response.dart';
import 'connectivity_group_itemlist_active_connectivity_configuration_response.dart';
import 'hub_response.dart';

/// Active connectivity configuration.
class const ActiveConnectivityConfigurationResponse({
  /// Groups for configuration
  final pulumi.Input<
    List<ConnectivityGroupItemlistActiveConnectivityConfigurationResponse>?
  >?
  appliesToGroups,

  /// Deployment time string.
  final pulumi.Input<String?>? commitTime,

  /// Effective configuration groups.
  final pulumi.Input<List<ConfigurationGroupResponse>?>? configurationGroups,

  /// Connectivity topology type.
  required final pulumi.Input<String> connectivityTopology,

  /// Flag if need to remove current existing peerings.
  final pulumi.Input<String?>? deleteExistingPeering,

  /// A description of the connectivity configuration.
  final pulumi.Input<String?>? description,

  /// A friendly name for the resource.
  final pulumi.Input<String?>? displayName,

  /// List of hubItems
  final pulumi.Input<List<HubResponse>?>? hubs,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Flag if global mesh is supported.
  final pulumi.Input<String?>? isGlobal,

  /// The provisioning state of the connectivity configuration resource.
  required final pulumi.Input<String> provisioningState,

  /// Deployment region.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appliesToGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ConnectivityGroupItemlistActiveConnectivityConfigurationResponse
            >,
            List<Map<String, dynamic>>
          >(
            appliesToGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectivityGroupItemlistActiveConnectivityConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'commitTime': ?commitTime,
      'configurationGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigurationGroupResponse>,
            List<Map<String, dynamic>>
          >(
            configurationGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationGroupResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'connectivityTopology': connectivityTopology,
      'deleteExistingPeering': ?deleteExistingPeering,
      'description': ?description,
      'displayName': ?displayName,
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
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appliesToGroups: pulumi.decodeOptionalInput(
        map['appliesToGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectivityGroupItemlistActiveConnectivityConfigurationResponse
              .fromMap,
        ),
      ),
      commitTime: pulumi.decodeOptionalInput(
        map['commitTime'],
        pulumi.decodeString,
      ),
      configurationGroups: pulumi.decodeOptionalInput(
        map['configurationGroups'],
        (value) =>
            pulumi.decodeObjectList(value, ConfigurationGroupResponse.fromMap),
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
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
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
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
