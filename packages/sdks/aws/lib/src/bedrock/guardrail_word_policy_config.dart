// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guardrail_word_policy_config_managed_word_lists_config.dart';
import 'guardrail_word_policy_config_words_config.dart';

class const GuardrailWordPolicyConfig({
  /// Config for the list of managed words. See `managedWordListsConfig` Block for more information.
  final pulumi.Input<List<GuardrailWordPolicyConfigManagedWordListsConfig>?>?
  managedWordListsConfigs,

  /// List of custom word configs. See `wordsConfig` Block for more information.
  final pulumi.Input<List<GuardrailWordPolicyConfigWordsConfig>?>? wordsConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedWordListsConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GuardrailWordPolicyConfigManagedWordListsConfig>,
            List<Map<String, dynamic>>
          >(
            managedWordListsConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GuardrailWordPolicyConfigManagedWordListsConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'wordsConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GuardrailWordPolicyConfigWordsConfig>,
            List<Map<String, dynamic>>
          >(
            wordsConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GuardrailWordPolicyConfigWordsConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedWordListsConfigs: pulumi.decodeOptionalInput(
        map['managedWordListsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GuardrailWordPolicyConfigManagedWordListsConfig.fromMap,
        ),
      ),
      wordsConfigs: pulumi.decodeOptionalInput(
        map['wordsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GuardrailWordPolicyConfigWordsConfig.fromMap,
        ),
      ),
    );
  }
}
