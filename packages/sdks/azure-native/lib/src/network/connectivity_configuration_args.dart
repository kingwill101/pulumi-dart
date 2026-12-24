// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connectivity_group_item.dart';
import 'hub.dart';

/// {@template pulumi_network_connectivity_configuration_args_doc}
/// The set of arguments for ConnectivityConfiguration.
/// {@endtemplate}
/// {@macro pulumi_network_connectivity_configuration_args_doc}
class const ConnectivityConfigurationArgs({
  /// Groups for configuration
  required final pulumi.Input<List<ConnectivityGroupItem>> appliesToGroups,

  /// The name of the network manager connectivity configuration.
  final pulumi.Input<String?>? configurationName,

  /// Connectivity topology type.
  required final pulumi.Input<dynamic> connectivityTopology,

  /// Flag if need to remove current existing peerings.
  final pulumi.Input<dynamic>? deleteExistingPeering,

  /// A description of the connectivity configuration.
  final pulumi.Input<String?>? description,

  /// List of hubItems
  final pulumi.Input<List<Hub>?>? hubs,

  /// Flag if global mesh is supported.
  final pulumi.Input<dynamic>? isGlobal,

  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appliesToGroups':
          pulumi.Input.mapInputValue<
            List<ConnectivityGroupItem>,
            List<Map<String, dynamic>>
          >(
            appliesToGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectivityGroupItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configurationName': ?configurationName,
      'connectivityTopology': connectivityTopology,
      'deleteExistingPeering': ?deleteExistingPeering,
      'description': ?description,
      'hubs':
          ?pulumi.Input.mapOptionalInputValue<
            List<Hub>,
            List<Map<String, dynamic>>
          >(
            hubs,
            (value) => pulumi.Input.encodeList<Hub, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'isGlobal': ?isGlobal,
      'networkManagerName': networkManagerName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appliesToGroups: pulumi.decodeInput(
        map['appliesToGroups'],
        (value) =>
            pulumi.decodeObjectList(value, ConnectivityGroupItem.fromMap),
      ),
      configurationName: pulumi.decodeOptionalInput(
        map['configurationName'],
        pulumi.decodeString,
      ),
      connectivityTopology: pulumi.decodeInput(
        map['connectivityTopology'],
        (value) => value,
      ),
      deleteExistingPeering: pulumi.decodeOptionalInput(
        map['deleteExistingPeering'],
        (value) => value,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      hubs: pulumi.decodeOptionalInput(
        map['hubs'],
        (value) => pulumi.decodeObjectList(value, Hub.fromMap),
      ),
      isGlobal: pulumi.decodeOptionalInput(map['isGlobal'], (value) => value),
      networkManagerName: pulumi.decodeInput(
        map['networkManagerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
