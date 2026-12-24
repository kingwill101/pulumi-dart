// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mhsmiprule.dart';
import 'mhsmservice_tag_rule.dart';
import 'mhsmvirtual_network_rule.dart';

/// A set of rules governing the network accessibility of a managed hsm pool.
class const MHSMNetworkRuleSet({
  /// Tells what traffic can bypass network rules. This can be 'AzureServices' or 'None'.  If not specified the default is 'AzureServices'.
  final pulumi.Input<dynamic>? bypass,

  /// The default action when no rule from ipRules and from virtualNetworkRules match. This is only used after the bypass property has been evaluated.
  final pulumi.Input<dynamic>? defaultAction,

  /// The list of IP address rules.
  final pulumi.Input<List<MHSMIPRule>?>? ipRules,

  /// The list of service tags.
  final pulumi.Input<List<MHSMServiceTagRule>?>? serviceTags,

  /// The list of virtual network rules.
  final pulumi.Input<List<MHSMVirtualNetworkRule>?>? virtualNetworkRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypass': ?bypass,
      'defaultAction': ?defaultAction,
      'ipRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<MHSMIPRule>,
            List<Map<String, dynamic>>
          >(
            ipRules,
            (value) =>
                pulumi.Input.encodeList<MHSMIPRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'serviceTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<MHSMServiceTagRule>,
            List<Map<String, dynamic>>
          >(
            serviceTags,
            (value) =>
                pulumi.Input.encodeList<
                  MHSMServiceTagRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'virtualNetworkRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<MHSMVirtualNetworkRule>,
            List<Map<String, dynamic>>
          >(
            virtualNetworkRules,
            (value) =>
                pulumi.Input.encodeList<
                  MHSMVirtualNetworkRule,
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
        (value) => pulumi.decodeObjectList(value, MHSMIPRule.fromMap),
      ),
      serviceTags: pulumi.decodeOptionalInput(
        map['serviceTags'],
        (value) => pulumi.decodeObjectList(value, MHSMServiceTagRule.fromMap),
      ),
      virtualNetworkRules: pulumi.decodeOptionalInput(
        map['virtualNetworkRules'],
        (value) =>
            pulumi.decodeObjectList(value, MHSMVirtualNetworkRule.fromMap),
      ),
    );
  }
}
