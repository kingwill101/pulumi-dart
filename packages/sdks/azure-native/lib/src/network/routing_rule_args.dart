// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routing_rule_next_hop.dart';
import 'routing_rule_route_destination.dart';

/// {@template pulumi_network_routing_rule_args_doc}
/// The set of arguments for RoutingRule.
/// {@endtemplate}
/// {@macro pulumi_network_routing_rule_args_doc}
class const RoutingRuleArgs({
  /// The name of the network manager Routing Configuration.
  required final pulumi.Input<String> configurationName,

  /// A description for this rule.
  final pulumi.Input<String?>? description,

  /// Indicates the destination for this particular rule.
  required final pulumi.Input<RoutingRuleRouteDestination> destination,

  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// Indicates the next hop for this particular rule.
  required final pulumi.Input<RoutingRuleNextHop> nextHop,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the network manager routing Configuration rule collection.
  required final pulumi.Input<String> ruleCollectionName,

  /// The name of the rule.
  final pulumi.Input<String?>? ruleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationName': configurationName,
      'description': ?description,
      'destination':
          pulumi.Input.mapInputValue<
            RoutingRuleRouteDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'networkManagerName': networkManagerName,
      'nextHop':
          pulumi.Input.mapInputValue<RoutingRuleNextHop, Map<String, dynamic>>(
            nextHop,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
      'ruleCollectionName': ruleCollectionName,
      'ruleName': ?ruleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationName: pulumi.decodeInput(
        map['configurationName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeObjectInput(
        map['destination'],
        RoutingRuleRouteDestination.fromMap,
      ),
      networkManagerName: pulumi.decodeInput(
        map['networkManagerName'],
        pulumi.decodeString,
      ),
      nextHop: pulumi.decodeObjectInput(
        map['nextHop'],
        RoutingRuleNextHop.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleCollectionName: pulumi.decodeInput(
        map['ruleCollectionName'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
    );
  }
}
