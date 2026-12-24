// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_load_balancer_pool_notification_filter_origin.dart';
import 'get_load_balancer_pool_notification_filter_pool.dart';

class const GetLoadBalancerPoolNotificationFilter({
  /// Filter options for a particular resource type (pool or origin). Use null to reset.
  required final pulumi.Input<GetLoadBalancerPoolNotificationFilterOrigin>
  origin,

  /// Filter options for a particular resource type (pool or origin). Use null to reset.
  required final pulumi.Input<GetLoadBalancerPoolNotificationFilterPool> pool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'origin':
          pulumi.Input.mapInputValue<
            GetLoadBalancerPoolNotificationFilterOrigin,
            Map<String, dynamic>
          >(origin, (value) => value.toMap()),
      'pool':
          pulumi.Input.mapInputValue<
            GetLoadBalancerPoolNotificationFilterPool,
            Map<String, dynamic>
          >(pool, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      origin: pulumi.decodeObjectInput(
        map['origin'],
        GetLoadBalancerPoolNotificationFilterOrigin.fromMap,
      ),
      pool: pulumi.decodeObjectInput(
        map['pool'],
        GetLoadBalancerPoolNotificationFilterPool.fromMap,
      ),
    );
  }
}
