// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TargetGroupTargetFailover({
  /// Indicates how the GWLB handles existing flows when a target is deregistered. Possible values are `rebalance` and `noRebalance`. Must match the attribute value set for `onUnhealthy`. Default: `noRebalance`.
  required final pulumi.Input<String> onDeregistration,

  /// Indicates how the GWLB handles existing flows when a target is unhealthy. Possible values are `rebalance` and `noRebalance`. Must match the attribute value set for `onDeregistration`. Default: `noRebalance`.
  required final pulumi.Input<String> onUnhealthy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'onDeregistration': onDeregistration,
      'onUnhealthy': onUnhealthy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      onDeregistration: pulumi.decodeInput(
        map['onDeregistration'],
        pulumi.decodeString,
      ),
      onUnhealthy: pulumi.decodeInput(map['onUnhealthy'], pulumi.decodeString),
    );
  }
}
