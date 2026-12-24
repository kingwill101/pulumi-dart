// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TargetGroupTargetHealthState({
  /// Indicates whether the load balancer terminates connections to unhealthy targets. Possible values are `true` or `false`. Default: `true`.
  required final pulumi.Input<bool> enableUnhealthyConnectionTermination,

  /// Indicates the time to wait for in-flight requests to complete when a target becomes unhealthy. The range is `0-360000`. This value has to be set only if `enableUnhealthyConnectionTermination` is set to false. Default: `0`.
  final pulumi.Input<int?>? unhealthyDrainingInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableUnhealthyConnectionTermination':
          enableUnhealthyConnectionTermination,
      'unhealthyDrainingInterval': ?unhealthyDrainingInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableUnhealthyConnectionTermination: pulumi.decodeInput(
        map['enableUnhealthyConnectionTermination'],
        pulumi.decodeBool,
      ),
      unhealthyDrainingInterval: pulumi.decodeOptionalInput(
        map['unhealthyDrainingInterval'],
        pulumi.decodeInt,
      ),
    );
  }
}
