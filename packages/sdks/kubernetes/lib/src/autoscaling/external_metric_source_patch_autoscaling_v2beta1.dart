// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/label_selector_patch.dart';

/// ExternalMetricSource indicates how to scale on a metric not associated with any Kubernetes object (for example length of queue in cloud messaging service, or QPS from loadbalancer running outside of cluster). Exactly one "target" type should be set.
class const ExternalMetricSourcePatchAutoscalingV2beta1({
  /// metricName is the name of the metric in question.
  final pulumi.Input<String?>? metricName,

  /// metricSelector is used to identify a specific time series within a given metric.
  final pulumi.Input<LabelSelectorPatch?>? metricSelector,

  /// targetAverageValue is the target per-pod value of global metric (as a quantity). Mutually exclusive with TargetValue.
  final pulumi.Input<String?>? targetAverageValue,

  /// targetValue is the target value of the metric (as a quantity). Mutually exclusive with TargetAverageValue.
  final pulumi.Input<String?>? targetValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricName': ?metricName,
      'metricSelector':
          ?pulumi.Input.mapOptionalInputValue<
            LabelSelectorPatch,
            Map<String, dynamic>
          >(metricSelector, (value) => value.toMap()),
      'targetAverageValue': ?targetAverageValue,
      'targetValue': ?targetValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricName: pulumi.decodeOptionalInput(
        map['metricName'],
        pulumi.decodeString,
      ),
      metricSelector: pulumi.decodeOptionalObjectInput(
        map['metricSelector'],
        LabelSelectorPatch.fromMap,
      ),
      targetAverageValue: pulumi.decodeOptionalInput(
        map['targetAverageValue'],
        pulumi.decodeString,
      ),
      targetValue: pulumi.decodeOptionalInput(
        map['targetValue'],
        pulumi.decodeString,
      ),
    );
  }
}
