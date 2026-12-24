// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionSecurityPolicyRuleMatchConfig({
  /// CIDR IP address range. Maximum number of srcIpRanges allowed is 10.
  final pulumi.Input<List<String>?>? srcIpRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'srcIpRanges': ?srcIpRanges};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      srcIpRanges: pulumi.decodeOptionalInput(
        map['srcIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
