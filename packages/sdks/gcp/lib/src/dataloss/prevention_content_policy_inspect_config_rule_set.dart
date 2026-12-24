// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_content_policy_inspect_config_rule_set_info_type.dart';
import 'prevention_content_policy_inspect_config_rule_set_rule.dart';

class const PreventionContentPolicyInspectConfigRuleSet({
  /// List of infoTypes this rule set is applied to.
  /// Structure is documented below.
  required final pulumi.Input<
    List<PreventionContentPolicyInspectConfigRuleSetInfoType>
  >
  infoTypes,

  /// Set of rules to be applied to infoTypes. The rules are applied in order.
  /// Structure is documented below.
  required final pulumi.Input<
    List<PreventionContentPolicyInspectConfigRuleSetRule>
  >
  rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'infoTypes':
          pulumi.Input.mapInputValue<
            List<PreventionContentPolicyInspectConfigRuleSetInfoType>,
            List<Map<String, dynamic>>
          >(
            infoTypes,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionContentPolicyInspectConfigRuleSetInfoType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rules':
          pulumi.Input.mapInputValue<
            List<PreventionContentPolicyInspectConfigRuleSetRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionContentPolicyInspectConfigRuleSetRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      infoTypes: pulumi.decodeInput(
        map['infoTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionContentPolicyInspectConfigRuleSetInfoType.fromMap,
        ),
      ),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionContentPolicyInspectConfigRuleSetRule.fromMap,
        ),
      ),
    );
  }
}
