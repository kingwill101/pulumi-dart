// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_network_manager_routing_rule_collection_network_manager_routing_rule_collection_args_doc}
/// The set of arguments for NetworkManagerRoutingRuleCollection.
/// {@endtemplate}
/// {@macro pulumi_network_network_manager_routing_rule_collection_network_manager_routing_rule_collection_args_doc}
class const NetworkManagerRoutingRuleCollectionArgs({
  /// Whether to enable the BGP route propagation. Defaults to `false`.
  final pulumi.Input<bool?>? bgpRoutePropagationEnabled,

  /// The description of the Network Manager Routing Rule Collection.
  final pulumi.Input<String?>? description,

  /// The name which should be used for this Network Manager Routing Rule Collection. Changing this forces a new Network Manager Routing Rule Collection to be created.
  final pulumi.Input<String?>? name,

  /// A list of Network Group IDs which this Network Manager Routing Rule Collection applies to.
  required final pulumi.Input<List<String>> networkGroupIds,

  /// The ID of the Network Manager Routing Configuration. Changing this forces a new Network Manager Routing Rule Collection to be created.
  required final pulumi.Input<String> routingConfigurationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpRoutePropagationEnabled': ?bgpRoutePropagationEnabled,
      'description': ?description,
      'name': ?name,
      'networkGroupIds': networkGroupIds,
      'routingConfigurationId': routingConfigurationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpRoutePropagationEnabled: pulumi.decodeOptionalInput(
        map['bgpRoutePropagationEnabled'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkGroupIds: pulumi.decodeInput(
        map['networkGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      routingConfigurationId: pulumi.decodeInput(
        map['routingConfigurationId'],
        pulumi.decodeString,
      ),
    );
  }
}
