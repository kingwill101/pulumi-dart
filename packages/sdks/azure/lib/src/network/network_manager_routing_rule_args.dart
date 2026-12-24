// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_manager_routing_rule_destination.dart';
import 'network_manager_routing_rule_next_hop.dart';

/// {@template pulumi_network_network_manager_routing_rule_network_manager_routing_rule_args_doc}
/// The set of arguments for NetworkManagerRoutingRule.
/// {@endtemplate}
/// {@macro pulumi_network_network_manager_routing_rule_network_manager_routing_rule_args_doc}
class const NetworkManagerRoutingRuleArgs({
  /// A description for the routing rule.
  final pulumi.Input<String?>? description,

  /// A `destination` block as defined below.
  required final pulumi.Input<NetworkManagerRoutingRuleDestination> destination,

  /// The name of the Network Manager Routing Rule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `nextHop` block as defined below.
  required final pulumi.Input<NetworkManagerRoutingRuleNextHop> nextHop,

  /// The ID of the Network Manager Routing Rule Collection to which this rule belongs. Changing this forces a new resource to be created.
  required final pulumi.Input<String> ruleCollectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'destination':
          pulumi.Input.mapInputValue<
            NetworkManagerRoutingRuleDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'name': ?name,
      'nextHop':
          pulumi.Input.mapInputValue<
            NetworkManagerRoutingRuleNextHop,
            Map<String, dynamic>
          >(nextHop, (value) => value.toMap()),
      'ruleCollectionId': ruleCollectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeObjectInput(
        map['destination'],
        NetworkManagerRoutingRuleDestination.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nextHop: pulumi.decodeObjectInput(
        map['nextHop'],
        NetworkManagerRoutingRuleNextHop.fromMap,
      ),
      ruleCollectionId: pulumi.decodeInput(
        map['ruleCollectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
