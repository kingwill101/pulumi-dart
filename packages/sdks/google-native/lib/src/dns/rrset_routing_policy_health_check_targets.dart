// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rrset_routing_policy_load_balancer_target.dart';

/// HealthCheckTargets describes endpoints to health-check when responding to Routing Policy queries. Only the healthy endpoints will be included in the response.
class const RRSetRoutingPolicyHealthCheckTargets({
  final pulumi.Input<List<RRSetRoutingPolicyLoadBalancerTarget>?>?
  internalLoadBalancers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'internalLoadBalancers':
          ?pulumi.Input.mapOptionalInputValue<
            List<RRSetRoutingPolicyLoadBalancerTarget>,
            List<Map<String, dynamic>>
          >(
            internalLoadBalancers,
            (value) =>
                pulumi.Input.encodeList<
                  RRSetRoutingPolicyLoadBalancerTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      internalLoadBalancers: pulumi.decodeOptionalInput(
        map['internalLoadBalancers'],
        (value) => pulumi.decodeObjectList(
          value,
          RRSetRoutingPolicyLoadBalancerTarget.fromMap,
        ),
      ),
    );
  }
}
