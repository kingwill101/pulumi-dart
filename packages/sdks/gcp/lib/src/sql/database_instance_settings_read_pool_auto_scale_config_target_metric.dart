// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseInstanceSettingsReadPoolAutoScaleConfigTargetMetric({
  /// Metric name for Read Pool Auto Scale.
  final pulumi.Input<String?>? metric,

  /// Target value for Read Pool Auto Scale.
  final pulumi.Input<double?>? targetValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'metric': ?metric, 'targetValue': ?targetValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metric: pulumi.decodeOptionalInput(map['metric'], pulumi.decodeString),
      targetValue: pulumi.decodeOptionalInput(
        map['targetValue'],
        pulumi.decodeNumber,
      ),
    );
  }
}
