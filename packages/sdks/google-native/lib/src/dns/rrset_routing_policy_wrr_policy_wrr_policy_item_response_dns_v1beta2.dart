// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rrset_routing_policy_health_check_targets_response_dns_v1beta2.dart';

/// A routing block which contains the routing information for one WRR item.
class const RRSetRoutingPolicyWrrPolicyWrrPolicyItemResponseDnsV1beta2({
  /// Endpoints that are health checked before making the routing decision. The unhealthy endpoints are omitted from the result. If all endpoints within a bucket are unhealthy, we choose a different bucket (sampled with respect to its weight) for responding. If DNSSEC is enabled for this zone, only one of rrdata or health_checked_targets can be set.
  required final pulumi.Input<
    RRSetRoutingPolicyHealthCheckTargetsResponseDnsV1beta2
  >
  healthCheckedTargets,
  required final pulumi.Input<String> kind,
  required final pulumi.Input<List<String>> rrdatas,

  /// DNSSEC generated signatures for all the rrdata within this item. Note that if health checked targets are provided for DNSSEC enabled zones, there's a restriction of 1 IP address per item.
  required final pulumi.Input<List<String>> signatureRrdatas,

  /// The weight corresponding to this WrrPolicyItem object. When multiple WrrPolicyItem objects are configured, the probability of returning an WrrPolicyItem object's data is proportional to its weight relative to the sum of weights configured for all items. This weight must be non-negative.
  required final pulumi.Input<double> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthCheckedTargets':
          pulumi.Input.mapInputValue<
            RRSetRoutingPolicyHealthCheckTargetsResponseDnsV1beta2,
            Map<String, dynamic>
          >(healthCheckedTargets, (value) => value.toMap()),
      'kind': kind,
      'rrdatas': rrdatas,
      'signatureRrdatas': signatureRrdatas,
      'weight': weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthCheckedTargets: pulumi.decodeObjectInput(
        map['healthCheckedTargets'],
        RRSetRoutingPolicyHealthCheckTargetsResponseDnsV1beta2.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      rrdatas: pulumi.decodeInput(
        map['rrdatas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      signatureRrdatas: pulumi.decodeInput(
        map['signatureRrdatas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeNumber),
    );
  }
}
