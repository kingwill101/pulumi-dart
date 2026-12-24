// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_control_parameter_spec_sub_parameter_sub_parameter_substitution_rule_attribute_substitution_rule.dart';
import 'cloud_control_parameter_spec_sub_parameter_sub_parameter_substitution_rule_placeholder_substitution_rule.dart';

class const CloudControlParameterSpecSubParameterSubParameterSubstitutionRule({
  /// Attribute at the given path is substituted entirely.
  /// Structure is documented below.
  final pulumi.Input<
    CloudControlParameterSpecSubParameterSubParameterSubstitutionRuleAttributeSubstitutionRule?
  >?
  attributeSubstitutionRule,

  /// Placeholder is substituted in the rendered string.
  /// Structure is documented below.
  final pulumi.Input<
    CloudControlParameterSpecSubParameterSubParameterSubstitutionRulePlaceholderSubstitutionRule?
  >?
  placeholderSubstitutionRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeSubstitutionRule':
          ?pulumi.Input.mapOptionalInputValue<
            CloudControlParameterSpecSubParameterSubParameterSubstitutionRuleAttributeSubstitutionRule,
            Map<String, dynamic>
          >(attributeSubstitutionRule, (value) => value.toMap()),
      'placeholderSubstitutionRule':
          ?pulumi.Input.mapOptionalInputValue<
            CloudControlParameterSpecSubParameterSubParameterSubstitutionRulePlaceholderSubstitutionRule,
            Map<String, dynamic>
          >(placeholderSubstitutionRule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeSubstitutionRule: pulumi.decodeOptionalObjectInput(
        map['attributeSubstitutionRule'],
        CloudControlParameterSpecSubParameterSubParameterSubstitutionRuleAttributeSubstitutionRule
            .fromMap,
      ),
      placeholderSubstitutionRule: pulumi.decodeOptionalObjectInput(
        map['placeholderSubstitutionRule'],
        CloudControlParameterSpecSubParameterSubParameterSubstitutionRulePlaceholderSubstitutionRule
            .fromMap,
      ),
    );
  }
}
