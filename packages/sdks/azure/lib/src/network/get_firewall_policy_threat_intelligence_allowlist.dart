// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFirewallPolicyThreatIntelligenceAllowlist({
  required final pulumi.Input<List<String>> fqdns,
  required final pulumi.Input<List<String>> ipAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fqdns': fqdns, 'ipAddresses': ipAddresses};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdns: pulumi.decodeInput(
        map['fqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipAddresses: pulumi.decodeInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
