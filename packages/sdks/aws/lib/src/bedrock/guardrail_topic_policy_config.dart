// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guardrail_topic_policy_config_tier_config.dart';
import 'guardrail_topic_policy_config_topics_config.dart';

class const GuardrailTopicPolicyConfig({
  /// Configuration block for the topic policy tier. See `topic_policy_config.tier_config` Block for more information.
  final pulumi.Input<List<GuardrailTopicPolicyConfigTierConfig>?>? tierConfigs,

  /// List of topic configs in topic policy. See `topicsConfig` Block for more information.
  final pulumi.Input<List<GuardrailTopicPolicyConfigTopicsConfig>?>?
  topicsConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tierConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GuardrailTopicPolicyConfigTierConfig>,
            List<Map<String, dynamic>>
          >(
            tierConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GuardrailTopicPolicyConfigTierConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'topicsConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GuardrailTopicPolicyConfigTopicsConfig>,
            List<Map<String, dynamic>>
          >(
            topicsConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GuardrailTopicPolicyConfigTopicsConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tierConfigs: pulumi.decodeOptionalInput(
        map['tierConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GuardrailTopicPolicyConfigTierConfig.fromMap,
        ),
      ),
      topicsConfigs: pulumi.decodeOptionalInput(
        map['topicsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GuardrailTopicPolicyConfigTopicsConfig.fromMap,
        ),
      ),
    );
  }
}
