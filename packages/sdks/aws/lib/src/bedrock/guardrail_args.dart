// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guardrail_content_policy_config.dart';
import 'guardrail_contextual_grounding_policy_config.dart';
import 'guardrail_cross_region_config.dart';
import 'guardrail_sensitive_information_policy_config.dart';
import 'guardrail_timeouts.dart';
import 'guardrail_topic_policy_config.dart';
import 'guardrail_word_policy_config.dart';

/// {@template pulumi_bedrock_guardrail_guardrail_args_doc}
/// The set of arguments for Guardrail.
/// {@endtemplate}
/// {@macro pulumi_bedrock_guardrail_guardrail_args_doc}
class const GuardrailArgs({
  /// Message to return when the guardrail blocks a prompt.
  required final pulumi.Input<String> blockedInputMessaging,

  /// Message to return when the guardrail blocks a model response.
  required final pulumi.Input<String> blockedOutputsMessaging,

  /// Content policy config for a guardrail. See `contentPolicyConfig` Block for more information.
  final pulumi.Input<GuardrailContentPolicyConfig?>? contentPolicyConfig,

  /// Contextual grounding policy config for a guardrail. See `contextualGroundingPolicyConfig` Block for more information.
  final pulumi.Input<GuardrailContextualGroundingPolicyConfig?>?
  contextualGroundingPolicyConfig,

  /// Configuration block to enable cross-region routing for bedrock guardrails. See `crossRegionConfig` Block for more information. See [available Regions](https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails-cross-region-support.html).
  final pulumi.Input<GuardrailCrossRegionConfig?>? crossRegionConfig,

  /// Description of the guardrail or its version.
  final pulumi.Input<String?>? description,

  /// KMS key with which the guardrail was encrypted at rest.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Name of the guardrail.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Sensitive information policy config for a guardrail. See `sensitiveInformationPolicyConfig` Block for more information.
  final pulumi.Input<GuardrailSensitiveInformationPolicyConfig?>?
  sensitiveInformationPolicyConfig,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<GuardrailTimeouts?>? timeouts,

  /// Topic policy config for a guardrail. See `topicPolicyConfig` Block for more information.
  final pulumi.Input<GuardrailTopicPolicyConfig?>? topicPolicyConfig,

  /// Word policy config for a guardrail. See `wordPolicyConfig` Block for more information.
  final pulumi.Input<GuardrailWordPolicyConfig?>? wordPolicyConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockedInputMessaging': blockedInputMessaging,
      'blockedOutputsMessaging': blockedOutputsMessaging,
      'contentPolicyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailContentPolicyConfig,
            Map<String, dynamic>
          >(contentPolicyConfig, (value) => value.toMap()),
      'contextualGroundingPolicyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailContextualGroundingPolicyConfig,
            Map<String, dynamic>
          >(contextualGroundingPolicyConfig, (value) => value.toMap()),
      'crossRegionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailCrossRegionConfig,
            Map<String, dynamic>
          >(crossRegionConfig, (value) => value.toMap()),
      'description': ?description,
      'kmsKeyArn': ?kmsKeyArn,
      'name': ?name,
      'region': ?region,
      'sensitiveInformationPolicyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailSensitiveInformationPolicyConfig,
            Map<String, dynamic>
          >(sensitiveInformationPolicyConfig, (value) => value.toMap()),
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'topicPolicyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailTopicPolicyConfig,
            Map<String, dynamic>
          >(topicPolicyConfig, (value) => value.toMap()),
      'wordPolicyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailWordPolicyConfig,
            Map<String, dynamic>
          >(wordPolicyConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockedInputMessaging: pulumi.decodeInput(
        map['blockedInputMessaging'],
        pulumi.decodeString,
      ),
      blockedOutputsMessaging: pulumi.decodeInput(
        map['blockedOutputsMessaging'],
        pulumi.decodeString,
      ),
      contentPolicyConfig: pulumi.decodeOptionalObjectInput(
        map['contentPolicyConfig'],
        GuardrailContentPolicyConfig.fromMap,
      ),
      contextualGroundingPolicyConfig: pulumi.decodeOptionalObjectInput(
        map['contextualGroundingPolicyConfig'],
        GuardrailContextualGroundingPolicyConfig.fromMap,
      ),
      crossRegionConfig: pulumi.decodeOptionalObjectInput(
        map['crossRegionConfig'],
        GuardrailCrossRegionConfig.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sensitiveInformationPolicyConfig: pulumi.decodeOptionalObjectInput(
        map['sensitiveInformationPolicyConfig'],
        GuardrailSensitiveInformationPolicyConfig.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        GuardrailTimeouts.fromMap,
      ),
      topicPolicyConfig: pulumi.decodeOptionalObjectInput(
        map['topicPolicyConfig'],
        GuardrailTopicPolicyConfig.fromMap,
      ),
      wordPolicyConfig: pulumi.decodeOptionalObjectInput(
        map['wordPolicyConfig'],
        GuardrailWordPolicyConfig.fromMap,
      ),
    );
  }
}
