// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_content_policy_inspect_config_rule_set_rule_adjustment_rule_adjust_by_image_findings_image_containment_type.dart';
import 'prevention_content_policy_inspect_config_rule_set_rule_adjustment_rule_adjust_by_image_findings_info_type.dart';

class const PreventionContentPolicyInspectConfigRuleSetRuleAdjustmentRuleAdjustByImageFindings({
  /// Specifies the required spatial relationship between the bounding boxes of the target finding and the context infoType findings.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionContentPolicyInspectConfigRuleSetRuleAdjustmentRuleAdjustByImageFindingsImageContainmentType?
  >?
  imageContainmentType,

  /// A list of image-supported infoTypes to be used as context for the adjustment rule.
  /// Structure is documented below.
  required final pulumi.Input<
    List<
      PreventionContentPolicyInspectConfigRuleSetRuleAdjustmentRuleAdjustByImageFindingsInfoType
    >
  >
  infoTypes,

  /// Minimum likelihood of the adjustByImageFindings infoTypes finding.
  /// Possible values are: `VERY_UNLIKELY`, `UNLIKELY`, `POSSIBLE`, `LIKELY`, `VERY_LIKELY`.
  required final pulumi.Input<String> minLikelihood,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageContainmentType':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionContentPolicyInspectConfigRuleSetRuleAdjustmentRuleAdjustByImageFindingsImageContainmentType,
            Map<String, dynamic>
          >(imageContainmentType, (value) => value.toMap()),
      'infoTypes':
          pulumi.Input.mapInputValue<
            List<
              PreventionContentPolicyInspectConfigRuleSetRuleAdjustmentRuleAdjustByImageFindingsInfoType
            >,
            List<Map<String, dynamic>>
          >(
            infoTypes,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionContentPolicyInspectConfigRuleSetRuleAdjustmentRuleAdjustByImageFindingsInfoType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'minLikelihood': minLikelihood,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageContainmentType: pulumi.decodeOptionalObjectInput(
        map['imageContainmentType'],
        PreventionContentPolicyInspectConfigRuleSetRuleAdjustmentRuleAdjustByImageFindingsImageContainmentType
            .fromMap,
      ),
      infoTypes: pulumi.decodeInput(
        map['infoTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionContentPolicyInspectConfigRuleSetRuleAdjustmentRuleAdjustByImageFindingsInfoType
              .fromMap,
        ),
      ),
      minLikelihood: pulumi.decodeInput(
        map['minLikelihood'],
        pulumi.decodeString,
      ),
    );
  }
}
