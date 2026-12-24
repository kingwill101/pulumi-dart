// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_content_policy_inspect_config_rule_set_rule_exclusion_rule_exclude_info_types_info_type_sensitivity_score.dart';

class const PreventionContentPolicyInspectConfigRuleSetRuleExclusionRuleExcludeInfoTypesInfoType({
  /// Name of the information type.
  required final pulumi.Input<String> name,

  /// Optional custom sensitivity for this InfoType.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionContentPolicyInspectConfigRuleSetRuleExclusionRuleExcludeInfoTypesInfoTypeSensitivityScore?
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
            PreventionContentPolicyInspectConfigRuleSetRuleExclusionRuleExcludeInfoTypesInfoTypeSensitivityScore,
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
        PreventionContentPolicyInspectConfigRuleSetRuleExclusionRuleExcludeInfoTypesInfoTypeSensitivityScore
            .fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
