// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipv4_firewall_rule_response.dart';

/// An array of firewall rules.
class const IPv4FirewallSettingsResponse({
  /// The indicator of enabling PBI service.
  final pulumi.Input<bool?>? enablePowerBIService,

  /// An array of firewall rules.
  final pulumi.Input<List<IPv4FirewallRuleResponse>?>? firewallRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enablePowerBIService': ?enablePowerBIService,
      'firewallRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<IPv4FirewallRuleResponse>,
            List<Map<String, dynamic>>
          >(
            firewallRules,
            (value) =>
                pulumi.Input.encodeList<
                  IPv4FirewallRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enablePowerBIService: pulumi.decodeOptionalInput(
        map['enablePowerBIService'],
        pulumi.decodeBool,
      ),
      firewallRules: pulumi.decodeOptionalInput(
        map['firewallRules'],
        (value) =>
            pulumi.decodeObjectList(value, IPv4FirewallRuleResponse.fromMap),
      ),
    );
  }
}
