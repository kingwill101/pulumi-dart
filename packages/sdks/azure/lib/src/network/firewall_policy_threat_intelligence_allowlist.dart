// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallPolicyThreatIntelligenceAllowlist({
  /// A list of FQDNs that will be skipped for threat detection.
  final pulumi.Input<List<String>?>? fqdns,

  /// A list of IP addresses or CIDR ranges that will be skipped for threat detection.
  final pulumi.Input<List<String>?>? ipAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fqdns': ?fqdns, 'ipAddresses': ?ipAddresses};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdns: pulumi.decodeOptionalInput(
        map['fqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipAddresses: pulumi.decodeOptionalInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
