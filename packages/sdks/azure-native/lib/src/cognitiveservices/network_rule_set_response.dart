// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_rule_response.dart';
import 'virtual_network_rule_response.dart';

/// A set of rules governing the network accessibility.
class const NetworkRuleSetResponse({
  /// Setting for trusted services.
  final pulumi.Input<String?>? bypass,

  /// The default action when no rule from ipRules and from virtualNetworkRules match. This is only used after the bypass property has been evaluated.
  final pulumi.Input<String?>? defaultAction,

  /// The list of IP address rules.
  final pulumi.Input<List<IpRuleResponse>?>? ipRules,

  /// The list of virtual network rules.
  final pulumi.Input<List<VirtualNetworkRuleResponse>?>? virtualNetworkRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypass': ?bypass,
      'defaultAction': ?defaultAction,
      'ipRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpRuleResponse>,
            List<Map<String, dynamic>>
          >(
            ipRules,
            (value) =>
                pulumi.Input.encodeList<IpRuleResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'virtualNetworkRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkRuleResponse>,
            List<Map<String, dynamic>>
          >(
            virtualNetworkRules,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bypass: pulumi.decodeOptionalInput(map['bypass'], pulumi.decodeString),
      defaultAction: pulumi.decodeOptionalInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      ipRules: pulumi.decodeOptionalInput(
        map['ipRules'],
        (value) => pulumi.decodeObjectList(value, IpRuleResponse.fromMap),
      ),
      virtualNetworkRules: pulumi.decodeOptionalInput(
        map['virtualNetworkRules'],
        (value) =>
            pulumi.decodeObjectList(value, VirtualNetworkRuleResponse.fromMap),
      ),
    );
  }
}
