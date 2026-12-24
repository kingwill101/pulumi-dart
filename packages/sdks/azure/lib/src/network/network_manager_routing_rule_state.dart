// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_manager_routing_rule_destination.dart';
import 'network_manager_routing_rule_next_hop.dart';

/// Input properties used for looking up and filtering NetworkManagerRoutingRule resources.
class const NetworkManagerRoutingRuleState({
  /// A description for the routing rule.
  final pulumi.Input<String?>? description,

  /// A `destination` block as defined below.
  final pulumi.Input<NetworkManagerRoutingRuleDestination?>? destination,

  /// The name of the Network Manager Routing Rule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `nextHop` block as defined below.
  final pulumi.Input<NetworkManagerRoutingRuleNextHop?>? nextHop,

  /// The ID of the Network Manager Routing Rule Collection to which this rule belongs. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? ruleCollectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'destination':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkManagerRoutingRuleDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'name': ?name,
      'nextHop':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkManagerRoutingRuleNextHop,
            Map<String, dynamic>
          >(nextHop, (value) => value.toMap()),
      'ruleCollectionId': ?ruleCollectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeOptionalObjectInput(
        map['destination'],
        NetworkManagerRoutingRuleDestination.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nextHop: pulumi.decodeOptionalObjectInput(
        map['nextHop'],
        NetworkManagerRoutingRuleNextHop.fromMap,
      ),
      ruleCollectionId: pulumi.decodeOptionalInput(
        map['ruleCollectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
