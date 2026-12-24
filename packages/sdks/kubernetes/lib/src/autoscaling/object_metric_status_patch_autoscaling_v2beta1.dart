// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/label_selector_patch.dart';
import 'cross_version_object_reference_patch_autoscaling_v2beta1.dart';

/// ObjectMetricStatus indicates the current value of a metric describing a kubernetes object (for example, hits-per-second on an Ingress object).
class const ObjectMetricStatusPatchAutoscalingV2beta1({
  /// averageValue is the current value of the average of the metric across all relevant pods (as a quantity)
  final pulumi.Input<String?>? averageValue,

  /// currentValue is the current value of the metric (as a quantity).
  final pulumi.Input<String?>? currentValue,

  /// metricName is the name of the metric in question.
  final pulumi.Input<String?>? metricName,

  /// selector is the string-encoded form of a standard kubernetes label selector for the given metric When set in the ObjectMetricSource, it is passed as an additional parameter to the metrics server for more specific metrics scoping. When unset, just the metricName will be used to gather metrics.
  final pulumi.Input<LabelSelectorPatch?>? selector,

  /// target is the described Kubernetes object.
  final pulumi.Input<CrossVersionObjectReferencePatchAutoscalingV2beta1?>?
  target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'averageValue': ?averageValue,
      'currentValue': ?currentValue,
      'metricName': ?metricName,
      'selector':
          ?pulumi.Input.mapOptionalInputValue<
            LabelSelectorPatch,
            Map<String, dynamic>
          >(selector, (value) => value.toMap()),
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            CrossVersionObjectReferencePatchAutoscalingV2beta1,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      averageValue: pulumi.decodeOptionalInput(
        map['averageValue'],
        pulumi.decodeString,
      ),
      currentValue: pulumi.decodeOptionalInput(
        map['currentValue'],
        pulumi.decodeString,
      ),
      metricName: pulumi.decodeOptionalInput(
        map['metricName'],
        pulumi.decodeString,
      ),
      selector: pulumi.decodeOptionalObjectInput(
        map['selector'],
        LabelSelectorPatch.fromMap,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        CrossVersionObjectReferencePatchAutoscalingV2beta1.fromMap,
      ),
    );
  }
}
