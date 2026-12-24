// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_inspect_template_inspect_config_rule_set_rule_exclusion_rule.dart';
import 'prevention_inspect_template_inspect_config_rule_set_rule_hotword_rule.dart';

class const PreventionInspectTemplateInspectConfigRuleSetRule({
  /// The rule that specifies conditions when findings of infoTypes specified in InspectionRuleSet are removed from results.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRule?
  >?
  exclusionRule,

  /// Hotword-based detection rule.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionInspectTemplateInspectConfigRuleSetRuleHotwordRule?
  >?
  hotwordRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusionRule':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRule,
            Map<String, dynamic>
          >(exclusionRule, (value) => value.toMap()),
      'hotwordRule':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionInspectTemplateInspectConfigRuleSetRuleHotwordRule,
            Map<String, dynamic>
          >(hotwordRule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusionRule: pulumi.decodeOptionalObjectInput(
        map['exclusionRule'],
        PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRule.fromMap,
      ),
      hotwordRule: pulumi.decodeOptionalObjectInput(
        map['hotwordRule'],
        PreventionInspectTemplateInspectConfigRuleSetRuleHotwordRule.fromMap,
      ),
    );
  }
}
