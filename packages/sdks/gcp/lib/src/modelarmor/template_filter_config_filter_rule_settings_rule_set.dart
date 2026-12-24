// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'template_filter_config_filter_rule_settings_rule_set_rule.dart';

class const TemplateFilterConfigFilterRuleSettingsRuleSet({
  /// List of filters this rule set is applied to.
  /// Possible values:
  /// PROMPT_INJECTION_AND_JAILBREAK
  /// RESPONSIBLE_AI
  required final pulumi.Input<List<String>> filterTypes,

  /// Set of rules to be applied to filterTypes.
  /// Structure is documented below.
  required final pulumi.Input<
    List<TemplateFilterConfigFilterRuleSettingsRuleSetRule>
  >
  rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filterTypes': filterTypes,
      'rules':
          pulumi.Input.mapInputValue<
            List<TemplateFilterConfigFilterRuleSettingsRuleSetRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  TemplateFilterConfigFilterRuleSettingsRuleSetRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterTypes: pulumi.decodeInput(
        map['filterTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          TemplateFilterConfigFilterRuleSettingsRuleSetRule.fromMap,
        ),
      ),
    );
  }
}
