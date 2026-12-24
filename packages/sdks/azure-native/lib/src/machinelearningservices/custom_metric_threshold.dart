// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitoring_threshold.dart';

class const CustomMetricThreshold({
  /// [Required] The user-defined metric to calculate.
  required final pulumi.Input<String> metric,

  /// The threshold value. If null, a default value will be set depending on the selected metric.
  final pulumi.Input<MonitoringThreshold?>? threshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metric': metric,
      'threshold':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringThreshold,
            Map<String, dynamic>
          >(threshold, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metric: pulumi.decodeInput(map['metric'], pulumi.decodeString),
      threshold: pulumi.decodeOptionalObjectInput(
        map['threshold'],
        MonitoringThreshold.fromMap,
      ),
    );
  }
}
