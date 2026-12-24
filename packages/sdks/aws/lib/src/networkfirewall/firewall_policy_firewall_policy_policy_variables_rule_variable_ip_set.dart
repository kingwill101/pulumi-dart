// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallPolicyFirewallPolicyPolicyVariablesRuleVariableIpSet({
  /// Set of IPv4 or IPv6 addresses in CIDR notation to use for the Suricata `HOME_NET` variable.
  required final pulumi.Input<List<String>> definitions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'definitions': definitions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definitions: pulumi.decodeInput(
        map['definitions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
