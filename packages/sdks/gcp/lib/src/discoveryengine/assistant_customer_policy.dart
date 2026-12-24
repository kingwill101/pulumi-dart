// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assistant_customer_policy_banned_phrase.dart';
import 'assistant_customer_policy_model_armor_config.dart';

class const AssistantCustomerPolicy({
  /// List of banned phrases.
  /// Structure is documented below.
  final pulumi.Input<List<AssistantCustomerPolicyBannedPhrase>?>? bannedPhrases,

  /// Model Armor configuration to be used for sanitizing user prompts and assistant responses.
  /// Structure is documented below.
  final pulumi.Input<AssistantCustomerPolicyModelArmorConfig?>?
  modelArmorConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bannedPhrases':
          ?pulumi.Input.mapOptionalInputValue<
            List<AssistantCustomerPolicyBannedPhrase>,
            List<Map<String, dynamic>>
          >(
            bannedPhrases,
            (value) =>
                pulumi.Input.encodeList<
                  AssistantCustomerPolicyBannedPhrase,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'modelArmorConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AssistantCustomerPolicyModelArmorConfig,
            Map<String, dynamic>
          >(modelArmorConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bannedPhrases: pulumi.decodeOptionalInput(
        map['bannedPhrases'],
        (value) => pulumi.decodeObjectList(
          value,
          AssistantCustomerPolicyBannedPhrase.fromMap,
        ),
      ),
      modelArmorConfig: pulumi.decodeOptionalObjectInput(
        map['modelArmorConfig'],
        AssistantCustomerPolicyModelArmorConfig.fromMap,
      ),
    );
  }
}
