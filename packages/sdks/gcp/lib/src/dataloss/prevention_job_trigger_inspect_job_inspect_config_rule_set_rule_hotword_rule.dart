// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_job_trigger_inspect_job_inspect_config_rule_set_rule_hotword_rule_hotword_regex.dart';
import 'prevention_job_trigger_inspect_job_inspect_config_rule_set_rule_hotword_rule_likelihood_adjustment.dart';
import 'prevention_job_trigger_inspect_job_inspect_config_rule_set_rule_hotword_rule_proximity.dart';

class const PreventionJobTriggerInspectJobInspectConfigRuleSetRuleHotwordRule({
  /// Regular expression pattern defining what qualifies as a hotword.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionJobTriggerInspectJobInspectConfigRuleSetRuleHotwordRuleHotwordRegex?
  >?
  hotwordRegex,

  /// Likelihood adjustment to apply to all matching findings.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionJobTriggerInspectJobInspectConfigRuleSetRuleHotwordRuleLikelihoodAdjustment?
  >?
  likelihoodAdjustment,

  /// Proximity of the finding within which the entire hotword must reside. The total length of the window cannot
  /// exceed 1000 characters. Note that the finding itself will be included in the window, so that hotwords may be
  /// used to match substrings of the finding itself. For example, the certainty of a phone number regex
  /// `(\d{3}) \d{3}-\d{4}` could be adjusted upwards if the area code is known to be the local area code of a company
  /// office using the hotword regex `(xxx)`, where `xxx` is the area code in question.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionJobTriggerInspectJobInspectConfigRuleSetRuleHotwordRuleProximity?
  >?
  proximity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hotwordRegex':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionJobTriggerInspectJobInspectConfigRuleSetRuleHotwordRuleHotwordRegex,
            Map<String, dynamic>
          >(hotwordRegex, (value) => value.toMap()),
      'likelihoodAdjustment':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionJobTriggerInspectJobInspectConfigRuleSetRuleHotwordRuleLikelihoodAdjustment,
            Map<String, dynamic>
          >(likelihoodAdjustment, (value) => value.toMap()),
      'proximity':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionJobTriggerInspectJobInspectConfigRuleSetRuleHotwordRuleProximity,
            Map<String, dynamic>
          >(proximity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hotwordRegex: pulumi.decodeOptionalObjectInput(
        map['hotwordRegex'],
        PreventionJobTriggerInspectJobInspectConfigRuleSetRuleHotwordRuleHotwordRegex
            .fromMap,
      ),
      likelihoodAdjustment: pulumi.decodeOptionalObjectInput(
        map['likelihoodAdjustment'],
        PreventionJobTriggerInspectJobInspectConfigRuleSetRuleHotwordRuleLikelihoodAdjustment
            .fromMap,
      ),
      proximity: pulumi.decodeOptionalObjectInput(
        map['proximity'],
        PreventionJobTriggerInspectJobInspectConfigRuleSetRuleHotwordRuleProximity
            .fromMap,
      ),
    );
  }
}
