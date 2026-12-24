// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/label_selector_patch.dart';

/// PodsMetricSource indicates how to scale on a metric describing each pod in the current scale target (for example, transactions-processed-per-second). The values will be averaged together before being compared to the target value.
class const PodsMetricSourcePatchAutoscalingV2beta1({
  /// metricName is the name of the metric in question
  final pulumi.Input<String?>? metricName,

  /// selector is the string-encoded form of a standard kubernetes label selector for the given metric When set, it is passed as an additional parameter to the metrics server for more specific metrics scoping When unset, just the metricName will be used to gather metrics.
  final pulumi.Input<LabelSelectorPatch?>? selector,

  /// targetAverageValue is the target value of the average of the metric across all relevant pods (as a quantity)
  final pulumi.Input<String?>? targetAverageValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricName': ?metricName,
      'selector':
          ?pulumi.Input.mapOptionalInputValue<
            LabelSelectorPatch,
            Map<String, dynamic>
          >(selector, (value) => value.toMap()),
      'targetAverageValue': ?targetAverageValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricName: pulumi.decodeOptionalInput(
        map['metricName'],
        pulumi.decodeString,
      ),
      selector: pulumi.decodeOptionalObjectInput(
        map['selector'],
        LabelSelectorPatch.fromMap,
      ),
      targetAverageValue: pulumi.decodeOptionalInput(
        map['targetAverageValue'],
        pulumi.decodeString,
      ),
    );
  }
}
