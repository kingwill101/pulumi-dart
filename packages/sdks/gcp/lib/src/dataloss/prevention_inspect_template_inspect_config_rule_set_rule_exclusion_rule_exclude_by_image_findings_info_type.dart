// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_inspect_template_inspect_config_rule_set_rule_exclusion_rule_exclude_by_image_findings_info_type_sensitivity_score.dart';

class const PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRuleExcludeByImageFindingsInfoType({
  /// Name of the information type.
  required final pulumi.Input<String> name,

  /// Optional custom sensitivity for this InfoType.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRuleExcludeByImageFindingsInfoTypeSensitivityScore?
  >?
  sensitivityScore,

  /// Version name for this InfoType.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'sensitivityScore':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRuleExcludeByImageFindingsInfoTypeSensitivityScore,
            Map<String, dynamic>
          >(sensitivityScore, (value) => value.toMap()),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sensitivityScore: pulumi.decodeOptionalObjectInput(
        map['sensitivityScore'],
        PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRuleExcludeByImageFindingsInfoTypeSensitivityScore
            .fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
