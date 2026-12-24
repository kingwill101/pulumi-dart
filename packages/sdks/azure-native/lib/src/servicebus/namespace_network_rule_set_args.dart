// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nwrule_set_ip_rules.dart';
import 'nwrule_set_virtual_network_rules.dart';

/// {@template pulumi_servicebus_namespace_network_rule_set_args_doc}
/// The set of arguments for NamespaceNetworkRuleSet.
/// {@endtemplate}
/// {@macro pulumi_servicebus_namespace_network_rule_set_args_doc}
class const NamespaceNetworkRuleSetArgs({
  /// Default Action for Network Rule Set
  final pulumi.Input<dynamic>? defaultAction,

  /// List of IpRules
  final pulumi.Input<List<NWRuleSetIpRules>?>? ipRules,

  /// The namespace name
  required final pulumi.Input<String> namespaceName,

  /// This determines if traffic is allowed over public network. By default it is enabled.
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Value that indicates whether Trusted Service Access is Enabled or not.
  final pulumi.Input<bool?>? trustedServiceAccessEnabled,

  /// List VirtualNetwork Rules
  final pulumi.Input<List<NWRuleSetVirtualNetworkRules>?>? virtualNetworkRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultAction': ?defaultAction,
      'ipRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<NWRuleSetIpRules>,
            List<Map<String, dynamic>>
          >(
            ipRules,
            (value) =>
                pulumi.Input.encodeList<NWRuleSetIpRules, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'namespaceName': namespaceName,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': resourceGroupName,
      'trustedServiceAccessEnabled': ?trustedServiceAccessEnabled,
      'virtualNetworkRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<NWRuleSetVirtualNetworkRules>,
            List<Map<String, dynamic>>
          >(
            virtualNetworkRules,
            (value) =>
                pulumi.Input.encodeList<
                  NWRuleSetVirtualNetworkRules,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultAction: pulumi.decodeOptionalInput(
        map['defaultAction'],
        (value) => value,
      ),
      ipRules: pulumi.decodeOptionalInput(
        map['ipRules'],
        (value) => pulumi.decodeObjectList(value, NWRuleSetIpRules.fromMap),
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      trustedServiceAccessEnabled: pulumi.decodeOptionalInput(
        map['trustedServiceAccessEnabled'],
        pulumi.decodeBool,
      ),
      virtualNetworkRules: pulumi.decodeOptionalInput(
        map['virtualNetworkRules'],
        (value) => pulumi.decodeObjectList(
          value,
          NWRuleSetVirtualNetworkRules.fromMap,
        ),
      ),
    );
  }
}
