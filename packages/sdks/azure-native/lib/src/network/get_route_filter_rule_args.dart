// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_route_filter_rule_args_doc}
/// Arguments for getRouteFilterRule.
/// {@endtemplate}
/// {@macro pulumi_network_get_route_filter_rule_args_doc}
class const GetRouteFilterRuleArgs({
  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the route filter.
  required final pulumi.Input<String> routeFilterName,

  /// The name of the rule.
  required final pulumi.Input<String> ruleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'routeFilterName': routeFilterName,
      'ruleName': ruleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routeFilterName: pulumi.decodeInput(
        map['routeFilterName'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeInput(map['ruleName'], pulumi.decodeString),
    );
  }
}
