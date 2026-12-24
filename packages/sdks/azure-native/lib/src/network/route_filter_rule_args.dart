// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_route_filter_rule_args_doc}
/// The set of arguments for RouteFilterRule.
/// {@endtemplate}
/// {@macro pulumi_network_route_filter_rule_args_doc}
class const RouteFilterRuleArgs({
  /// The access type of the rule.
  required final pulumi.Input<dynamic> access,

  /// The collection for bgp community values to filter on. e.g. ['12076:5010','12076:5020'].
  required final pulumi.Input<List<String>> communities,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the route filter.
  required final pulumi.Input<String> routeFilterName,

  /// The rule type of the rule.
  required final pulumi.Input<dynamic> routeFilterRuleType,

  /// The name of the route filter rule.
  final pulumi.Input<String?>? ruleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access': access,
      'communities': communities,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'routeFilterName': routeFilterName,
      'routeFilterRuleType': routeFilterRuleType,
      'ruleName': ?ruleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      access: pulumi.decodeInput(map['access'], (value) => value),
      communities: pulumi.decodeInput(
        map['communities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routeFilterName: pulumi.decodeInput(
        map['routeFilterName'],
        pulumi.decodeString,
      ),
      routeFilterRuleType: pulumi.decodeInput(
        map['routeFilterRuleType'],
        (value) => value,
      ),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
    );
  }
}
