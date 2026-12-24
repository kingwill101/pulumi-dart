// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_manager_routing_group_item.dart';

/// {@template pulumi_network_routing_rule_collection_args_doc}
/// The set of arguments for RoutingRuleCollection.
/// {@endtemplate}
/// {@macro pulumi_network_routing_rule_collection_args_doc}
class const RoutingRuleCollectionArgs({
  /// Groups for configuration
  required final pulumi.Input<List<NetworkManagerRoutingGroupItem>> appliesTo,

  /// The name of the network manager Routing Configuration.
  required final pulumi.Input<String> configurationName,

  /// A description of the routing rule collection.
  final pulumi.Input<String?>? description,

  /// Determines whether BGP route propagation is enabled. Defaults to true.
  final pulumi.Input<dynamic>? disableBgpRoutePropagation,

  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the network manager routing Configuration rule collection.
  final pulumi.Input<String?>? ruleCollectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appliesTo':
          pulumi.Input.mapInputValue<
            List<NetworkManagerRoutingGroupItem>,
            List<Map<String, dynamic>>
          >(
            appliesTo,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkManagerRoutingGroupItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configurationName': configurationName,
      'description': ?description,
      'disableBgpRoutePropagation': ?disableBgpRoutePropagation,
      'networkManagerName': networkManagerName,
      'resourceGroupName': resourceGroupName,
      'ruleCollectionName': ?ruleCollectionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appliesTo: pulumi.decodeInput(
        map['appliesTo'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkManagerRoutingGroupItem.fromMap,
        ),
      ),
      configurationName: pulumi.decodeInput(
        map['configurationName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disableBgpRoutePropagation: pulumi.decodeOptionalInput(
        map['disableBgpRoutePropagation'],
        (value) => value,
      ),
      networkManagerName: pulumi.decodeInput(
        map['networkManagerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleCollectionName: pulumi.decodeOptionalInput(
        map['ruleCollectionName'],
        pulumi.decodeString,
      ),
    );
  }
}
