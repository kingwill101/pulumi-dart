// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSecurityPolicyRuleMatchConfig({
  /// Set of IP addresses or ranges (IPV4 or IPV6) in CIDR notation to match against inbound traffic. There is a limit of 10 IP ranges per rule. A value of '*' matches all IPs (can be used to override the default behavior).
  required final pulumi.Input<List<String>> srcIpRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'srcIpRanges': srcIpRanges};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      srcIpRanges: pulumi.decodeInput(
        map['srcIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
