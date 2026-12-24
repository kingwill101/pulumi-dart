import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFirewallPolicyFirewallPolicyPolicyVariableRuleVariableIpSet({
  /// Set of IPv4 or IPv6 addresses in CIDR notation used for the Suricata `HOME_NET` variable.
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
