// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/label_selector.dart';

/// PodsMetricSource indicates how to scale on a metric describing each pod in the current scale target (for example, transactions-processed-per-second). The values will be averaged together before being compared to the target value.
class const PodsMetricSourceAutoscalingV2beta1({
  /// metricName is the name of the metric in question
  required final pulumi.Input<String> metricName,

  /// selector is the string-encoded form of a standard kubernetes label selector for the given metric When set, it is passed as an additional parameter to the metrics server for more specific metrics scoping When unset, just the metricName will be used to gather metrics.
  final pulumi.Input<LabelSelector?>? selector,

  /// targetAverageValue is the target value of the average of the metric across all relevant pods (as a quantity)
  required final pulumi.Input<String> targetAverageValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricName': metricName,
      'selector':
          ?pulumi.Input.mapOptionalInputValue<
            LabelSelector,
            Map<String, dynamic>
          >(selector, (value) => value.toMap()),
      'targetAverageValue': targetAverageValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      selector: pulumi.decodeOptionalObjectInput(
        map['selector'],
        LabelSelector.fromMap,
      ),
      targetAverageValue: pulumi.decodeInput(
        map['targetAverageValue'],
        pulumi.decodeString,
      ),
    );
  }
}
