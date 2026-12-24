// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_rule.dart';
import 'virtual_network_rule.dart';

/// A set of rules governing the network accessibility.
class const NetworkRuleSet({
  /// Setting for trusted services.
  final pulumi.Input<dynamic>? bypass,

  /// The default action when no rule from ipRules and from virtualNetworkRules match. This is only used after the bypass property has been evaluated.
  final pulumi.Input<dynamic>? defaultAction,

  /// The list of IP address rules.
  final pulumi.Input<List<IpRule>?>? ipRules,

  /// The list of virtual network rules.
  final pulumi.Input<List<VirtualNetworkRule>?>? virtualNetworkRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypass': ?bypass,
      'defaultAction': ?defaultAction,
      'ipRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpRule>,
            List<Map<String, dynamic>>
          >(
            ipRules,
            (value) => pulumi.Input.encodeList<IpRule, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'virtualNetworkRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkRule>,
            List<Map<String, dynamic>>
          >(
            virtualNetworkRules,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bypass: pulumi.decodeOptionalInput(map['bypass'], (value) => value),
      defaultAction: pulumi.decodeOptionalInput(
        map['defaultAction'],
        (value) => value,
      ),
      ipRules: pulumi.decodeOptionalInput(
        map['ipRules'],
        (value) => pulumi.decodeObjectList(value, IpRule.fromMap),
      ),
      virtualNetworkRules: pulumi.decodeOptionalInput(
        map['virtualNetworkRules'],
        (value) => pulumi.decodeObjectList(value, VirtualNetworkRule.fromMap),
      ),
    );
  }
}
