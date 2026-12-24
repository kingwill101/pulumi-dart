// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rrset_routing_policy_load_balancer_target_response.dart';

/// HealthCheckTargets describes endpoints to health-check when responding to Routing Policy queries. Only the healthy endpoints will be included in the response.
class const RRSetRoutingPolicyHealthCheckTargetsResponse({
  required final pulumi.Input<
    List<RRSetRoutingPolicyLoadBalancerTargetResponse>
  >
  internalLoadBalancers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'internalLoadBalancers':
          pulumi.Input.mapInputValue<
            List<RRSetRoutingPolicyLoadBalancerTargetResponse>,
            List<Map<String, dynamic>>
          >(
            internalLoadBalancers,
            (value) =>
                pulumi.Input.encodeList<
                  RRSetRoutingPolicyLoadBalancerTargetResponse,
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
          RRSetRoutingPolicyLoadBalancerTargetResponse.fromMap,
        ),
      ),
    );
  }
}
