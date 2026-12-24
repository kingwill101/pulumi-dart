// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_content_policy_inspect_config_custom_info_type_detection_rule_hotword_rule_hotword_regex.dart';
import 'prevention_content_policy_inspect_config_custom_info_type_detection_rule_hotword_rule_likelihood_adjustment.dart';
import 'prevention_content_policy_inspect_config_custom_info_type_detection_rule_hotword_rule_proximity.dart';

class const PreventionContentPolicyInspectConfigCustomInfoTypeDetectionRuleHotwordRule({
  /// Regular expression pattern defining what qualifies as a hotword.
  /// Structure is documented below.
  required final pulumi.Input<
    PreventionContentPolicyInspectConfigCustomInfoTypeDetectionRuleHotwordRuleHotwordRegex
  >
  hotwordRegex,

  /// Likelihood adjustment to apply to all matching findings.
  /// Structure is documented below.
  required final pulumi.Input<
    PreventionContentPolicyInspectConfigCustomInfoTypeDetectionRuleHotwordRuleLikelihoodAdjustment
  >
  likelihoodAdjustment,

  /// Proximity of the finding within which the entire hotword must reside. The total length of the window cannot
  /// exceed 1000 characters.
  /// Structure is documented below.
  required final pulumi.Input<
    PreventionContentPolicyInspectConfigCustomInfoTypeDetectionRuleHotwordRuleProximity
  >
  proximity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hotwordRegex':
          pulumi.Input.mapInputValue<
            PreventionContentPolicyInspectConfigCustomInfoTypeDetectionRuleHotwordRuleHotwordRegex,
            Map<String, dynamic>
          >(hotwordRegex, (value) => value.toMap()),
      'likelihoodAdjustment':
          pulumi.Input.mapInputValue<
            PreventionContentPolicyInspectConfigCustomInfoTypeDetectionRuleHotwordRuleLikelihoodAdjustment,
            Map<String, dynamic>
          >(likelihoodAdjustment, (value) => value.toMap()),
      'proximity':
          pulumi.Input.mapInputValue<
            PreventionContentPolicyInspectConfigCustomInfoTypeDetectionRuleHotwordRuleProximity,
            Map<String, dynamic>
          >(proximity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hotwordRegex: pulumi.decodeObjectInput(
        map['hotwordRegex'],
        PreventionContentPolicyInspectConfigCustomInfoTypeDetectionRuleHotwordRuleHotwordRegex
            .fromMap,
      ),
      likelihoodAdjustment: pulumi.decodeObjectInput(
        map['likelihoodAdjustment'],
        PreventionContentPolicyInspectConfigCustomInfoTypeDetectionRuleHotwordRuleLikelihoodAdjustment
            .fromMap,
      ),
      proximity: pulumi.decodeObjectInput(
        map['proximity'],
        PreventionContentPolicyInspectConfigCustomInfoTypeDetectionRuleHotwordRuleProximity
            .fromMap,
      ),
    );
  }
}
