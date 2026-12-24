// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_hub_namespace_network_rulesets_ip_rule.dart';
import 'event_hub_namespace_network_rulesets_virtual_network_rule.dart';

class const EventHubNamespaceNetworkRulesets({
  /// The default action to take when a rule is not matched. Possible values are `Allow` and `Deny`.
  required final pulumi.Input<String> defaultAction,

  /// One or more `ipRule` blocks as defined below.
  final pulumi.Input<List<EventHubNamespaceNetworkRulesetsIpRule>?>? ipRules,

  /// Is public network access enabled for the EventHub Namespace? Defaults to `true`.
  ///
  /// &gt; **Note:** The public network access setting at the network rule sets level should be the same as it's at the namespace level.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// Whether Trusted Microsoft Services are allowed to bypass firewall.
  final pulumi.Input<bool?>? trustedServiceAccessEnabled,

  /// One or more `virtualNetworkRule` blocks as defined below.
  final pulumi.Input<List<EventHubNamespaceNetworkRulesetsVirtualNetworkRule>?>?
  virtualNetworkRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultAction': defaultAction,
      'ipRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<EventHubNamespaceNetworkRulesetsIpRule>,
            List<Map<String, dynamic>>
          >(
            ipRules,
            (value) =>
                pulumi.Input.encodeList<
                  EventHubNamespaceNetworkRulesetsIpRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'trustedServiceAccessEnabled': ?trustedServiceAccessEnabled,
      'virtualNetworkRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<EventHubNamespaceNetworkRulesetsVirtualNetworkRule>,
            List<Map<String, dynamic>>
          >(
            virtualNetworkRules,
            (value) =>
                pulumi.Input.encodeList<
                  EventHubNamespaceNetworkRulesetsVirtualNetworkRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultAction: pulumi.decodeInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      ipRules: pulumi.decodeOptionalInput(
        map['ipRules'],
        (value) => pulumi.decodeObjectList(
          value,
          EventHubNamespaceNetworkRulesetsIpRule.fromMap,
        ),
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      trustedServiceAccessEnabled: pulumi.decodeOptionalInput(
        map['trustedServiceAccessEnabled'],
        pulumi.decodeBool,
      ),
      virtualNetworkRules: pulumi.decodeOptionalInput(
        map['virtualNetworkRules'],
        (value) => pulumi.decodeObjectList(
          value,
          EventHubNamespaceNetworkRulesetsVirtualNetworkRule.fromMap,
        ),
      ),
    );
  }
}
