// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_filter_rule.dart';

/// {@template pulumi_network_route_filter_route_filter_args_doc}
/// The set of arguments for RouteFilter.
/// {@endtemplate}
/// {@macro pulumi_network_route_filter_route_filter_args_doc}
class const RouteFilterArgs({
  /// The Azure Region where the Route Filter should exist. Changing this forces a new Route Filter to be created.
  final pulumi.Input<String?>? location,

  /// The Name which should be used for this Route Filter.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Route Filter should exist. Changing this forces a new Route Filter to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `rule` block as defined below.
  final pulumi.Input<RouteFilterRule?>? rule,

  /// A mapping of tags which should be assigned to the Route Filter.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'rule':
          ?pulumi.Input.mapOptionalInputValue<
            RouteFilterRule,
            Map<String, dynamic>
          >(rule, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rule: pulumi.decodeOptionalObjectInput(
        map['rule'],
        RouteFilterRule.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
