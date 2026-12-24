// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rrset_routing_policy_load_balancer_target_response_dns_v1beta2.dart';

/// HealthCheckTargets describes endpoints to health-check when responding to Routing Policy queries. Only the healthy endpoints will be included in the response.
class const RRSetRoutingPolicyHealthCheckTargetsResponseDnsV1beta2({
  required final pulumi.Input<
    List<RRSetRoutingPolicyLoadBalancerTargetResponseDnsV1beta2>
  >
  internalLoadBalancers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'internalLoadBalancers':
          pulumi.Input.mapInputValue<
            List<RRSetRoutingPolicyLoadBalancerTargetResponseDnsV1beta2>,
            List<Map<String, dynamic>>
          >(
            internalLoadBalancers,
            (value) =>
                pulumi.Input.encodeList<
                  RRSetRoutingPolicyLoadBalancerTargetResponseDnsV1beta2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      internalLoadBalancers: pulumi.decodeInput(
        map['internalLoadBalancers'],
        (value) => pulumi.decodeObjectList(
          value,
          RRSetRoutingPolicyLoadBalancerTargetResponseDnsV1beta2.fromMap,
        ),
      ),
    );
  }
}
