// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_scaling_resource_metric_response.dart';

/// Describes the average load trigger used for auto scaling.
class const AverageLoadScalingTriggerResponse({
  /// Enumerates the triggers for auto scaling.
  /// Expected value is 'AverageLoad'.
  required final pulumi.Input<String> kind,

  /// Lower load threshold (if average load is below this threshold, service will scale down).
  required final pulumi.Input<double> lowerLoadThreshold,

  /// Description of the metric that is used for scaling.
  required final pulumi.Input<AutoScalingResourceMetricResponse> metric,

  /// Scale interval that indicates how often will this trigger be checked.
  required final pulumi.Input<int> scaleIntervalInSeconds,

  /// Upper load threshold (if average load is above this threshold, service will scale up).
  required final pulumi.Input<double> upperLoadThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'lowerLoadThreshold': lowerLoadThreshold,
      'metric':
          pulumi.Input.mapInputValue<
            AutoScalingResourceMetricResponse,
            Map<String, dynamic>
          >(metric, (value) => value.toMap()),
      'scaleIntervalInSeconds': scaleIntervalInSeconds,
      'upperLoadThreshold': upperLoadThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      lowerLoadThreshold: pulumi.decodeInput(
        map['lowerLoadThreshold'],
        pulumi.decodeNumber,
      ),
      metric: pulumi.decodeObjectInput(
        map['metric'],
        AutoScalingResourceMetricResponse.fromMap,
      ),
      scaleIntervalInSeconds: pulumi.decodeInput(
        map['scaleIntervalInSeconds'],
        pulumi.decodeInt,
      ),
      upperLoadThreshold: pulumi.decodeInput(
        map['upperLoadThreshold'],
        pulumi.decodeNumber,
      ),
    );
  }
}
