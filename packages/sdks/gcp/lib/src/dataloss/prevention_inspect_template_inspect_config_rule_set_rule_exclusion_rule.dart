// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_inspect_template_inspect_config_rule_set_rule_exclusion_rule_dictionary.dart';
import 'prevention_inspect_template_inspect_config_rule_set_rule_exclusion_rule_exclude_by_hotword.dart';
import 'prevention_inspect_template_inspect_config_rule_set_rule_exclusion_rule_exclude_by_image_findings.dart';
import 'prevention_inspect_template_inspect_config_rule_set_rule_exclusion_rule_exclude_info_types.dart';
import 'prevention_inspect_template_inspect_config_rule_set_rule_exclusion_rule_regex.dart';

class const PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRule({
  /// Dictionary which defines the rule.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRuleDictionary?
  >?
  dictionary,

  /// Drop if the hotword rule is contained in the proximate context.
  /// For tabular data, the context includes the column name.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRuleExcludeByHotword?
  >?
  excludeByHotword,

  /// The rule to exclude image findings based on spatial relationships with other image findings.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRuleExcludeByImageFindings?
  >?
  excludeByImageFindings,

  /// Set of infoTypes for which findings would affect this rule.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRuleExcludeInfoTypes?
  >?
  excludeInfoTypes,

  /// How the rule is applied. See the documentation for more information: https://cloud.google.com/dlp/docs/reference/rest/v2/InspectConfig#MatchingType
  /// Possible values are: `MATCHING_TYPE_FULL_MATCH`, `MATCHING_TYPE_PARTIAL_MATCH`, `MATCHING_TYPE_INVERSE_MATCH`, `MATCHING_TYPE_RULE_SPECIFIC`.
  required final pulumi.Input<String> matchingType,

  /// Regular expression which defines the rule.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRuleRegex?
  >?
  regex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dictionary':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRuleDictionary,
            Map<String, dynamic>
          >(dictionary, (value) => value.toMap()),
      'excludeByHotword':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRuleExcludeByHotword,
            Map<String, dynamic>
          >(excludeByHotword, (value) => value.toMap()),
      'excludeByImageFindings':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRuleExcludeByImageFindings,
            Map<String, dynamic>
          >(excludeByImageFindings, (value) => value.toMap()),
      'excludeInfoTypes':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRuleExcludeInfoTypes,
            Map<String, dynamic>
          >(excludeInfoTypes, (value) => value.toMap()),
      'matchingType': matchingType,
      'regex':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRuleRegex,
            Map<String, dynamic>
          >(regex, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dictionary: pulumi.decodeOptionalObjectInput(
        map['dictionary'],
        PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRuleDictionary
            .fromMap,
      ),
      excludeByHotword: pulumi.decodeOptionalObjectInput(
        map['excludeByHotword'],
        PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRuleExcludeByHotword
            .fromMap,
      ),
      excludeByImageFindings: pulumi.decodeOptionalObjectInput(
        map['excludeByImageFindings'],
        PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRuleExcludeByImageFindings
            .fromMap,
      ),
      excludeInfoTypes: pulumi.decodeOptionalObjectInput(
        map['excludeInfoTypes'],
        PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRuleExcludeInfoTypes
            .fromMap,
      ),
      matchingType: pulumi.decodeInput(
        map['matchingType'],
        pulumi.decodeString,
      ),
      regex: pulumi.decodeOptionalObjectInput(
        map['regex'],
        PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRuleRegex
            .fromMap,
      ),
    );
  }
}
