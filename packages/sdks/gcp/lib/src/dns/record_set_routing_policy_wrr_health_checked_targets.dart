// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'record_set_routing_policy_wrr_health_checked_targets_internal_load_balancer.dart';

class const RecordSetRoutingPolicyWrrHealthCheckedTargets({
  /// The list of external endpoint addresses to health check.
  final pulumi.Input<List<String>?>? externalEndpoints,

  /// The list of internal load balancers to health check.
  /// Structure is documented below.
  final pulumi.Input<
    List<RecordSetRoutingPolicyWrrHealthCheckedTargetsInternalLoadBalancer>?
  >?
  internalLoadBalancers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalEndpoints': ?externalEndpoints,
      'internalLoadBalancers':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RecordSetRoutingPolicyWrrHealthCheckedTargetsInternalLoadBalancer
            >,
            List<Map<String, dynamic>>
          >(
            internalLoadBalancers,
            (value) =>
                pulumi.Input.encodeList<
                  RecordSetRoutingPolicyWrrHealthCheckedTargetsInternalLoadBalancer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalEndpoints: pulumi.decodeOptionalInput(
        map['externalEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      internalLoadBalancers: pulumi.decodeOptionalInput(
        map['internalLoadBalancers'],
        (value) => pulumi.decodeObjectList(
          value,
          RecordSetRoutingPolicyWrrHealthCheckedTargetsInternalLoadBalancer
              .fromMap,
        ),
      ),
    );
  }
}
