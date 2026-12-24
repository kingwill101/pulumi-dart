// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFirewallFirewallStatusCapacityUsageSummaryCidrIpSetReference({
  /// Total number of CIDR blocks used by the IP set references in a firewall.
  required final pulumi.Input<int> resolvedCidrCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resolvedCidrCount': resolvedCidrCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resolvedCidrCount: pulumi.decodeInput(
        map['resolvedCidrCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
