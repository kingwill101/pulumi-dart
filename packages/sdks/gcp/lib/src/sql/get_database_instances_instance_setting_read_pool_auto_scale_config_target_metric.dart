// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatabaseInstancesInstanceSettingReadPoolAutoScaleConfigTargetMetric({
  /// Metric name for Read Pool Auto Scale.
  required final pulumi.Input<String> metric,

  /// Target value for Read Pool Auto Scale.
  required final pulumi.Input<double> targetValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'metric': metric, 'targetValue': targetValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metric: pulumi.decodeInput(map['metric'], pulumi.decodeString),
      targetValue: pulumi.decodeInput(map['targetValue'], pulumi.decodeNumber),
    );
  }
}
