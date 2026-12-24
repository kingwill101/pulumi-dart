// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancersResultRuleOverridesAdaptiveRouting({
  /// Extends zero-downtime failover of requests to healthy origins from alternate pools, when no healthy alternate exists in the same pool, according to the failover order defined by traffic and origin steering. When set false (the default) zero-downtime failover will only occur between origins within the same pool. See `sessionAffinityAttributes` for control over when sessions are broken or reassigned.
  required final pulumi.Input<bool> failoverAcrossPools,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'failoverAcrossPools': failoverAcrossPools};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failoverAcrossPools: pulumi.decodeInput(
        map['failoverAcrossPools'],
        pulumi.decodeBool,
      ),
    );
  }
}
