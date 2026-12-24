// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_network_rule_set_ip_rule.dart';

class const RegistryNetworkRuleSet({
  /// The behaviour for requests matching no rules. Either `Allow` or `Deny`. Defaults to `Allow`
  final pulumi.Input<String?>? defaultAction,

  /// One or more `ipRule` blocks as defined below.
  ///
  /// &gt; **Note:** `networkRuleSet` is only supported with the `Premium` SKU at this time.
  ///
  /// &gt; **Note:** Azure automatically configures Network Rules - to remove these, you'll need to specify an `networkRuleSet` block with `defaultAction` set to `Deny`.
  final pulumi.Input<List<RegistryNetworkRuleSetIpRule>?>? ipRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultAction': ?defaultAction,
      'ipRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegistryNetworkRuleSetIpRule>,
            List<Map<String, dynamic>>
          >(
            ipRules,
            (value) =>
                pulumi.Input.encodeList<
                  RegistryNetworkRuleSetIpRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultAction: pulumi.decodeOptionalInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      ipRules: pulumi.decodeOptionalInput(
        map['ipRules'],
        (value) => pulumi.decodeObjectList(
          value,
          RegistryNetworkRuleSetIpRule.fromMap,
        ),
      ),
    );
  }
}
