// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/label_selector.dart';

/// ExternalMetricStatus indicates the current value of a global metric not associated with any Kubernetes object.
class const ExternalMetricStatusAutoscalingV2beta1({
  /// currentAverageValue is the current value of metric averaged over autoscaled pods.
  final pulumi.Input<String?>? currentAverageValue,

  /// currentValue is the current value of the metric (as a quantity)
  required final pulumi.Input<String> currentValue,

  /// metricName is the name of a metric used for autoscaling in metric system.
  required final pulumi.Input<String> metricName,

  /// metricSelector is used to identify a specific time series within a given metric.
  final pulumi.Input<LabelSelector?>? metricSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentAverageValue': ?currentAverageValue,
      'currentValue': currentValue,
      'metricName': metricName,
      'metricSelector':
          ?pulumi.Input.mapOptionalInputValue<
            LabelSelector,
            Map<String, dynamic>
          >(metricSelector, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentAverageValue: pulumi.decodeOptionalInput(
        map['currentAverageValue'],
        pulumi.decodeString,
      ),
      currentValue: pulumi.decodeInput(
        map['currentValue'],
        pulumi.decodeString,
      ),
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      metricSelector: pulumi.decodeOptionalObjectInput(
        map['metricSelector'],
        LabelSelector.fromMap,
      ),
    );
  }
}
