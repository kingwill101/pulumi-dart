// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_load_balancer_pools_result_notification_filter_origin.dart';
import 'get_load_balancer_pools_result_notification_filter_pool.dart';

class const GetLoadBalancerPoolsResultNotificationFilter({
  /// Filter options for a particular resource type (pool or origin). Use null to reset.
  required final pulumi.Input<
    GetLoadBalancerPoolsResultNotificationFilterOrigin
  >
  origin,

  /// Filter options for a particular resource type (pool or origin). Use null to reset.
  required final pulumi.Input<GetLoadBalancerPoolsResultNotificationFilterPool>
  pool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'origin':
          pulumi.Input.mapInputValue<
            GetLoadBalancerPoolsResultNotificationFilterOrigin,
            Map<String, dynamic>
          >(origin, (value) => value.toMap()),
      'pool':
          pulumi.Input.mapInputValue<
            GetLoadBalancerPoolsResultNotificationFilterPool,
            Map<String, dynamic>
          >(pool, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      origin: pulumi.decodeObjectInput(
        map['origin'],
        GetLoadBalancerPoolsResultNotificationFilterOrigin.fromMap,
      ),
      pool: pulumi.decodeObjectInput(
        map['pool'],
        GetLoadBalancerPoolsResultNotificationFilterPool.fromMap,
      ),
    );
  }
}
