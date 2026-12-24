// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a scaling trigger related to an average load of a metric/resource of a partition.
class const AveragePartitionLoadScalingTriggerResponse({
  /// Enumerates the ways that a service can be partitioned.
  /// Expected value is 'AveragePartitionLoadTrigger'.
  required final pulumi.Input<String> kind,

  /// The lower limit of the load below which a scale in operation should be performed.
  required final pulumi.Input<double> lowerLoadThreshold,

  /// The name of the metric for which usage should be tracked.
  required final pulumi.Input<String> metricName,

  /// The period in seconds on which a decision is made whether to scale or not. This property should come in ISO 8601 format "hh:mm:ss".
  required final pulumi.Input<String> scaleInterval,

  /// The upper limit of the load beyond which a scale out operation should be performed.
  required final pulumi.Input<double> upperLoadThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'lowerLoadThreshold': lowerLoadThreshold,
      'metricName': metricName,
      'scaleInterval': scaleInterval,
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
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      scaleInterval: pulumi.decodeInput(
        map['scaleInterval'],
        pulumi.decodeString,
      ),
      upperLoadThreshold: pulumi.decodeInput(
        map['upperLoadThreshold'],
        pulumi.decodeNumber,
      ),
    );
  }
}
