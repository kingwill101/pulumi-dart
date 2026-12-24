// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExpressGatewayServiceScalingTarget({
  /// Metric to use for auto-scaling. Valid values are `AVERAGE_CPU`, `AVERAGE_MEMORY` and `REQUEST_COUNT_PER_TARGET`.
  required final pulumi.Input<String> autoScalingMetric,

  /// Target value for the auto-scaling metric (as a percentage). Defaults to `60`.
  required final pulumi.Input<int> autoScalingTargetValue,

  /// Maximum number of tasks to run. Defaults to `20`.
  required final pulumi.Input<int> maxTaskCount,

  /// Minimum number of tasks to run. Defaults to `1`.
  required final pulumi.Input<int> minTaskCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoScalingMetric': autoScalingMetric,
      'autoScalingTargetValue': autoScalingTargetValue,
      'maxTaskCount': maxTaskCount,
      'minTaskCount': minTaskCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoScalingMetric: pulumi.decodeInput(
        map['autoScalingMetric'],
        pulumi.decodeString,
      ),
      autoScalingTargetValue: pulumi.decodeInput(
        map['autoScalingTargetValue'],
        pulumi.decodeInt,
      ),
      maxTaskCount: pulumi.decodeInput(map['maxTaskCount'], pulumi.decodeInt),
      minTaskCount: pulumi.decodeInput(map['minTaskCount'], pulumi.decodeInt),
    );
  }
}
