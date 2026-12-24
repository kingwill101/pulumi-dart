// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_pool_notification_filter_origin.dart';
import 'load_balancer_pool_notification_filter_pool.dart';

class const LoadBalancerPoolNotificationFilter({
  /// Filter options for a particular resource type (pool or origin). Use null to reset.
  final pulumi.Input<LoadBalancerPoolNotificationFilterOrigin?>? origin,

  /// Filter options for a particular resource type (pool or origin). Use null to reset.
  final pulumi.Input<LoadBalancerPoolNotificationFilterPool?>? pool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'origin':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerPoolNotificationFilterOrigin,
            Map<String, dynamic>
          >(origin, (value) => value.toMap()),
      'pool':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerPoolNotificationFilterPool,
            Map<String, dynamic>
          >(pool, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      origin: pulumi.decodeOptionalObjectInput(
        map['origin'],
        LoadBalancerPoolNotificationFilterOrigin.fromMap,
      ),
      pool: pulumi.decodeOptionalObjectInput(
        map['pool'],
        LoadBalancerPoolNotificationFilterPool.fromMap,
      ),
    );
  }
}
