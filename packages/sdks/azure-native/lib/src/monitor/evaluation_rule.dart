// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_detection_rule.dart';
import 'threshold_rule.dart';

/// Evaluation rule for a signal definition
class const EvaluationRule({
  /// Degraded rule with static threshold. When used, dynamicDetectionRule must not be set.
  final pulumi.Input<ThresholdRule?>? degradedRule,

  /// Configure to use ML-based dynamic thresholds. When used, degradedRule and unhealthyRule must not be set.
  final pulumi.Input<DynamicDetectionRule?>? dynamicDetectionRule,

  /// Unhealthy rule with static threshold. When used, dynamicDetectionRule must not be set.
  final pulumi.Input<ThresholdRule?>? unhealthyRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'degradedRule':
          ?pulumi.Input.mapOptionalInputValue<
            ThresholdRule,
            Map<String, dynamic>
          >(degradedRule, (value) => value.toMap()),
      'dynamicDetectionRule':
          ?pulumi.Input.mapOptionalInputValue<
            DynamicDetectionRule,
            Map<String, dynamic>
          >(dynamicDetectionRule, (value) => value.toMap()),
      'unhealthyRule':
          ?pulumi.Input.mapOptionalInputValue<
            ThresholdRule,
            Map<String, dynamic>
          >(unhealthyRule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      degradedRule: pulumi.decodeOptionalObjectInput(
        map['degradedRule'],
        ThresholdRule.fromMap,
      ),
      dynamicDetectionRule: pulumi.decodeOptionalObjectInput(
        map['dynamicDetectionRule'],
        DynamicDetectionRule.fromMap,
      ),
      unhealthyRule: pulumi.decodeOptionalObjectInput(
        map['unhealthyRule'],
        ThresholdRule.fromMap,
      ),
    );
  }
}
