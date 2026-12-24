// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mhsmiprule_response.dart';
import 'mhsmservice_tag_rule_response.dart';
import 'mhsmvirtual_network_rule_response.dart';

/// A set of rules governing the network accessibility of a managed hsm pool.
class const MHSMNetworkRuleSetResponse({
  /// Tells what traffic can bypass network rules. This can be 'AzureServices' or 'None'.  If not specified the default is 'AzureServices'.
  final pulumi.Input<String?>? bypass,

  /// The default action when no rule from ipRules and from virtualNetworkRules match. This is only used after the bypass property has been evaluated.
  final pulumi.Input<String?>? defaultAction,

  /// The list of IP address rules.
  final pulumi.Input<List<MHSMIPRuleResponse>?>? ipRules,

  /// The list of service tags.
  final pulumi.Input<List<MHSMServiceTagRuleResponse>?>? serviceTags,

  /// The list of virtual network rules.
  final pulumi.Input<List<MHSMVirtualNetworkRuleResponse>?>?
  virtualNetworkRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypass': ?bypass,
      'defaultAction': ?defaultAction,
      'ipRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<MHSMIPRuleResponse>,
            List<Map<String, dynamic>>
          >(
            ipRules,
            (value) =>
                pulumi.Input.encodeList<
                  MHSMIPRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<MHSMServiceTagRuleResponse>,
            List<Map<String, dynamic>>
          >(
            serviceTags,
            (value) =>
                pulumi.Input.encodeList<
                  MHSMServiceTagRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'virtualNetworkRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<MHSMVirtualNetworkRuleResponse>,
            List<Map<String, dynamic>>
          >(
            virtualNetworkRules,
            (value) =>
                pulumi.Input.encodeList<
                  MHSMVirtualNetworkRuleResponse,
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
        (value) => pulumi.decodeObjectList(value, MHSMIPRuleResponse.fromMap),
      ),
      serviceTags: pulumi.decodeOptionalInput(
        map['serviceTags'],
        (value) =>
            pulumi.decodeObjectList(value, MHSMServiceTagRuleResponse.fromMap),
      ),
      virtualNetworkRules: pulumi.decodeOptionalInput(
        map['virtualNetworkRules'],
        (value) => pulumi.decodeObjectList(
          value,
          MHSMVirtualNetworkRuleResponse.fromMap,
        ),
      ),
    );
  }
}
