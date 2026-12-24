// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_content_policy_inspect_config_rule_set_rule_adjustment_rule_adjust_by_matching_info_types_info_type.dart';

class const PreventionContentPolicyInspectConfigRuleSetRuleAdjustmentRuleAdjustByMatchingInfoTypes({
  /// Sensitive Data Protection adjusts the likelihood of a finding if that finding also matches one of these infoTypes.
  /// Structure is documented below.
  required final pulumi.Input<
    List<
      PreventionContentPolicyInspectConfigRuleSetRuleAdjustmentRuleAdjustByMatchingInfoTypesInfoType
    >
  >
  infoTypes,

  /// How the adjustment rule is applied.
  /// Possible values are: `MATCHING_TYPE_FULL_MATCH`, `MATCHING_TYPE_PARTIAL_MATCH`, `MATCHING_TYPE_INVERSE_MATCH`.
  required final pulumi.Input<String> matchingType,

  /// Minimum likelihood of the adjustByMatchingInfoTypes infoTypes finding.
  /// Possible values are: `VERY_UNLIKELY`, `UNLIKELY`, `POSSIBLE`, `LIKELY`, `VERY_LIKELY`.
  required final pulumi.Input<String> minLikelihood,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'infoTypes':
          pulumi.Input.mapInputValue<
            List<
              PreventionContentPolicyInspectConfigRuleSetRuleAdjustmentRuleAdjustByMatchingInfoTypesInfoType
            >,
            List<Map<String, dynamic>>
          >(
            infoTypes,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionContentPolicyInspectConfigRuleSetRuleAdjustmentRuleAdjustByMatchingInfoTypesInfoType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'matchingType': matchingType,
      'minLikelihood': minLikelihood,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      infoTypes: pulumi.decodeInput(
        map['infoTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionContentPolicyInspectConfigRuleSetRuleAdjustmentRuleAdjustByMatchingInfoTypesInfoType
              .fromMap,
        ),
      ),
      matchingType: pulumi.decodeInput(
        map['matchingType'],
        pulumi.decodeString,
      ),
      minLikelihood: pulumi.decodeInput(
        map['minLikelihood'],
        pulumi.decodeString,
      ),
    );
  }
}
