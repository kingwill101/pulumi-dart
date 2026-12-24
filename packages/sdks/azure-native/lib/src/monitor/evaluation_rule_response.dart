// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_detection_rule_response.dart';
import 'threshold_rule_response.dart';

/// Evaluation rule for a signal definition
class const EvaluationRuleResponse({
  /// Degraded rule with static threshold. When used, dynamicDetectionRule must not be set.
  final pulumi.Input<ThresholdRuleResponse?>? degradedRule,

  /// Configure to use ML-based dynamic thresholds. When used, degradedRule and unhealthyRule must not be set.
  final pulumi.Input<DynamicDetectionRuleResponse?>? dynamicDetectionRule,

  /// Unhealthy rule with static threshold. When used, dynamicDetectionRule must not be set.
  final pulumi.Input<ThresholdRuleResponse?>? unhealthyRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'degradedRule':
          ?pulumi.Input.mapOptionalInputValue<
            ThresholdRuleResponse,
            Map<String, dynamic>
          >(degradedRule, (value) => value.toMap()),
      'dynamicDetectionRule':
          ?pulumi.Input.mapOptionalInputValue<
            DynamicDetectionRuleResponse,
            Map<String, dynamic>
          >(dynamicDetectionRule, (value) => value.toMap()),
      'unhealthyRule':
          ?pulumi.Input.mapOptionalInputValue<
            ThresholdRuleResponse,
            Map<String, dynamic>
          >(unhealthyRule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      degradedRule: pulumi.decodeOptionalObjectInput(
        map['degradedRule'],
        ThresholdRuleResponse.fromMap,
      ),
      dynamicDetectionRule: pulumi.decodeOptionalObjectInput(
        map['dynamicDetectionRule'],
        DynamicDetectionRuleResponse.fromMap,
      ),
      unhealthyRule: pulumi.decodeOptionalObjectInput(
        map['unhealthyRule'],
        ThresholdRuleResponse.fromMap,
      ),
    );
  }
}
