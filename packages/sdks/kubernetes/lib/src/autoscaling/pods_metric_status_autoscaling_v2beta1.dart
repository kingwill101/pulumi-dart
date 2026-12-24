// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/label_selector.dart';

/// PodsMetricStatus indicates the current value of a metric describing each pod in the current scale target (for example, transactions-processed-per-second).
class const PodsMetricStatusAutoscalingV2beta1({
  /// currentAverageValue is the current value of the average of the metric across all relevant pods (as a quantity)
  required final pulumi.Input<String> currentAverageValue,

  /// metricName is the name of the metric in question
  required final pulumi.Input<String> metricName,

  /// selector is the string-encoded form of a standard kubernetes label selector for the given metric When set in the PodsMetricSource, it is passed as an additional parameter to the metrics server for more specific metrics scoping. When unset, just the metricName will be used to gather metrics.
  final pulumi.Input<LabelSelector?>? selector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentAverageValue': currentAverageValue,
      'metricName': metricName,
      'selector':
          ?pulumi.Input.mapOptionalInputValue<
            LabelSelector,
            Map<String, dynamic>
          >(selector, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentAverageValue: pulumi.decodeInput(
        map['currentAverageValue'],
        pulumi.decodeString,
      ),
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      selector: pulumi.decodeOptionalObjectInput(
        map['selector'],
        LabelSelector.fromMap,
      ),
    );
  }
}
