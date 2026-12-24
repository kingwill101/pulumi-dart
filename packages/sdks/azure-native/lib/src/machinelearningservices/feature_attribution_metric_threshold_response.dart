// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitoring_threshold_response.dart';

class const FeatureAttributionMetricThresholdResponse({
  /// [Required] The feature attribution metric to calculate.
  required final pulumi.Input<String> metric,

  /// The threshold value. If null, a default value will be set depending on the selected metric.
  final pulumi.Input<MonitoringThresholdResponse?>? threshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metric': metric,
      'threshold':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringThresholdResponse,
            Map<String, dynamic>
          >(threshold, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metric: pulumi.decodeInput(map['metric'], pulumi.decodeString),
      threshold: pulumi.decodeOptionalObjectInput(
        map['threshold'],
        MonitoringThresholdResponse.fromMap,
      ),
    );
  }
}
