// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetFirewallPolicyFirewallPolicyPolicyVariableRuleVariableIpSet {
  /// Set of IPv4 or IPv6 addresses in CIDR notation used for the Suricata `HOME_NET` variable.
  final pulumi.Input<List<String>> definitions;

  /// Creates a new [GetFirewallPolicyFirewallPolicyPolicyVariableRuleVariableIpSet].
  /// [definitions] Set of IPv4 or IPv6 addresses in CIDR notation used for the Suricata `HOME_NET` variable.
  const GetFirewallPolicyFirewallPolicyPolicyVariableRuleVariableIpSet({
    required this.definitions,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definitions': definitions,
    };
  }

  factory GetFirewallPolicyFirewallPolicyPolicyVariableRuleVariableIpSet.fromMap(Map<String, dynamic> map) {
    return GetFirewallPolicyFirewallPolicyPolicyVariableRuleVariableIpSet(
      definitions: pulumi.Input.fromValue((map['definitions'] as List).cast<String>()),
    );
  }
}
