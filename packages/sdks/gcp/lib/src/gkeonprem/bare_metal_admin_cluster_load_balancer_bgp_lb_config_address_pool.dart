// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BareMetalAdminClusterLoadBalancerBgpLbConfigAddressPool({
  /// The addresses that are part of this pool.
  final pulumi.Input<List<String>?>? addresses,

  /// This avoids buggy consumer devices mistakenly
  /// dropping IPv4 traffic for those special IP addresses.
  final pulumi.Input<bool?>? avoidBuggyIps,

  /// If true, prevent IP addresses from being automatically assigned.
  final pulumi.Input<bool?>? manualAssign,

  /// (Optional)
  final pulumi.Input<String?>? pool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addresses': ?addresses,
      'avoidBuggyIps': ?avoidBuggyIps,
      'manualAssign': ?manualAssign,
      'pool': ?pool,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addresses: pulumi.decodeOptionalInput(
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
      pool: pulumi.decodeOptionalInput(map['pool'], pulumi.decodeString),
    );
  }
}
