// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_content_policy_inspect_config_rule_set_rule_exclusion_rule_dictionary_cloud_storage_path.dart';
import 'prevention_content_policy_inspect_config_rule_set_rule_exclusion_rule_dictionary_word_list.dart';

class const PreventionContentPolicyInspectConfigRuleSetRuleExclusionRuleDictionary({
  /// Newline-delimited file of words in Cloud Storage. Only a single file is accepted.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionContentPolicyInspectConfigRuleSetRuleExclusionRuleDictionaryCloudStoragePath?
  >?
  cloudStoragePath,

  /// List of words or phrases to search for.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionContentPolicyInspectConfigRuleSetRuleExclusionRuleDictionaryWordList?
  >?
  wordList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudStoragePath':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionContentPolicyInspectConfigRuleSetRuleExclusionRuleDictionaryCloudStoragePath,
            Map<String, dynamic>
          >(cloudStoragePath, (value) => value.toMap()),
      'wordList':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionContentPolicyInspectConfigRuleSetRuleExclusionRuleDictionaryWordList,
            Map<String, dynamic>
          >(wordList, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudStoragePath: pulumi.decodeOptionalObjectInput(
        map['cloudStoragePath'],
        PreventionContentPolicyInspectConfigRuleSetRuleExclusionRuleDictionaryCloudStoragePath
            .fromMap,
      ),
      wordList: pulumi.decodeOptionalObjectInput(
        map['wordList'],
        PreventionContentPolicyInspectConfigRuleSetRuleExclusionRuleDictionaryWordList
            .fromMap,
      ),
    );
  }
}
