// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/condition.dart';
import 'load_balancer_status.dart';

/// ServiceStatus represents the current status of a service.
class const ServiceStatus({
  /// Current service state
  final pulumi.Input<List<Condition>?>? conditions,

  /// LoadBalancer contains the current status of the load-balancer, if one is present.
  final pulumi.Input<LoadBalancerStatus?>? loadBalancer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<Condition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) => pulumi.Input.encodeList<Condition, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'loadBalancer':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerStatus,
            Map<String, dynamic>
          >(loadBalancer, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, Condition.fromMap),
      ),
      loadBalancer: pulumi.decodeOptionalObjectInput(
        map['loadBalancer'],
        LoadBalancerStatus.fromMap,
      ),
    );
  }
}
