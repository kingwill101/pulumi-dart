// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_content_policy_inspect_config_rule_set_rule_hotword_rule_hotword_regex.dart';
import 'prevention_content_policy_inspect_config_rule_set_rule_hotword_rule_likelihood_adjustment.dart';
import 'prevention_content_policy_inspect_config_rule_set_rule_hotword_rule_proximity.dart';

class const PreventionContentPolicyInspectConfigRuleSetRuleHotwordRule({
  /// Regular expression pattern defining what qualifies as a hotword.
  /// Structure is documented below.
  required final pulumi.Input<
    PreventionContentPolicyInspectConfigRuleSetRuleHotwordRuleHotwordRegex
  >
  hotwordRegex,

  /// Likelihood adjustment to apply to all matching findings.
  /// Structure is documented below.
  required final pulumi.Input<
    PreventionContentPolicyInspectConfigRuleSetRuleHotwordRuleLikelihoodAdjustment
  >
  likelihoodAdjustment,

  /// Proximity of the finding within which the entire hotword must reside. The total length of the window cannot
  /// exceed 1000 characters.
  /// Structure is documented below.
  required final pulumi.Input<
    PreventionContentPolicyInspectConfigRuleSetRuleHotwordRuleProximity
  >
  proximity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hotwordRegex':
          pulumi.Input.mapInputValue<
            PreventionContentPolicyInspectConfigRuleSetRuleHotwordRuleHotwordRegex,
            Map<String, dynamic>
          >(hotwordRegex, (value) => value.toMap()),
      'likelihoodAdjustment':
          pulumi.Input.mapInputValue<
            PreventionContentPolicyInspectConfigRuleSetRuleHotwordRuleLikelihoodAdjustment,
            Map<String, dynamic>
          >(likelihoodAdjustment, (value) => value.toMap()),
      'proximity':
          pulumi.Input.mapInputValue<
            PreventionContentPolicyInspectConfigRuleSetRuleHotwordRuleProximity,
            Map<String, dynamic>
          >(proximity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hotwordRegex: pulumi.decodeObjectInput(
        map['hotwordRegex'],
        PreventionContentPolicyInspectConfigRuleSetRuleHotwordRuleHotwordRegex
            .fromMap,
      ),
      likelihoodAdjustment: pulumi.decodeObjectInput(
        map['likelihoodAdjustment'],
        PreventionContentPolicyInspectConfigRuleSetRuleHotwordRuleLikelihoodAdjustment
            .fromMap,
      ),
      proximity: pulumi.decodeObjectInput(
        map['proximity'],
        PreventionContentPolicyInspectConfigRuleSetRuleHotwordRuleProximity
            .fromMap,
      ),
    );
  }
}
