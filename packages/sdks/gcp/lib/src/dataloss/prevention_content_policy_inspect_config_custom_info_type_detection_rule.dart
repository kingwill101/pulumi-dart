// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_content_policy_inspect_config_custom_info_type_detection_rule_hotword_rule.dart';

class const PreventionContentPolicyInspectConfigCustomInfoTypeDetectionRule({
  /// Hotword-based detection rule.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionContentPolicyInspectConfigCustomInfoTypeDetectionRuleHotwordRule?
  >?
  hotwordRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hotwordRule':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionContentPolicyInspectConfigCustomInfoTypeDetectionRuleHotwordRule,
            Map<String, dynamic>
          >(hotwordRule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hotwordRule: pulumi.decodeOptionalObjectInput(
        map['hotwordRule'],
        PreventionContentPolicyInspectConfigCustomInfoTypeDetectionRuleHotwordRule
            .fromMap,
      ),
    );
  }
}
