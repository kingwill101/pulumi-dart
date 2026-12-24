// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VMwareClusterLoadBalancerMetalLbConfigAddressPool({
  /// The addresses that are part of this pool. Each address
  /// must be either in the CIDR form (1.2.3.0/24) or range
  /// form (1.2.3.1-1.2.3.5).
  required final pulumi.Input<List<String>> addresses,

  /// If true, avoid using IPs ending in .0 or .255.
  /// This avoids buggy consumer devices mistakenly dropping IPv4 traffic for
  /// those special IP addresses.
  final pulumi.Input<bool?>? avoidBuggyIps,

  /// If true, prevent IP addresses from being automatically assigned.
  ///
  /// &lt;a name="nestedDataplaneV2"&gt;&lt;/a&gt;The `dataplaneV2` block supports:
  final pulumi.Input<bool?>? manualAssign,

  /// The name of the address pool.
  required final pulumi.Input<String> pool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addresses': addresses,
      'avoidBuggyIps': ?avoidBuggyIps,
      'manualAssign': ?manualAssign,
      'pool': pool,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addresses: pulumi.decodeInput(
        map['addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      avoidBuggyIps: pulumi.decodeOptionalInput(
        map['avoidBuggyIps'],
        pulumi.decodeBool,
      ),
      manualAssign: pulumi.decodeOptionalInput(
        map['manualAssign'],
        pulumi.decodeBool,
      ),
      pool: pulumi.decodeInput(map['pool'], pulumi.decodeString),
    );
  }
}
