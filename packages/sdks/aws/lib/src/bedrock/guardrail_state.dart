// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guardrail_content_policy_config.dart';
import 'guardrail_contextual_grounding_policy_config.dart';
import 'guardrail_cross_region_config.dart';
import 'guardrail_sensitive_information_policy_config.dart';
import 'guardrail_timeouts.dart';
import 'guardrail_topic_policy_config.dart';
import 'guardrail_word_policy_config.dart';

/// Input properties used for looking up and filtering Guardrail resources.
class const GuardrailState({
  /// Message to return when the guardrail blocks a prompt.
  final pulumi.Input<String?>? blockedInputMessaging,

  /// Message to return when the guardrail blocks a model response.
  final pulumi.Input<String?>? blockedOutputsMessaging,

  /// Content policy config for a guardrail. See `contentPolicyConfig` Block for more information.
  final pulumi.Input<GuardrailContentPolicyConfig?>? contentPolicyConfig,

  /// Contextual grounding policy config for a guardrail. See `contextualGroundingPolicyConfig` Block for more information.
  final pulumi.Input<GuardrailContextualGroundingPolicyConfig?>?
  contextualGroundingPolicyConfig,

  /// Date and time the Guardrail was created, in RFC3339 format.
  final pulumi.Input<String?>? createdAt,

  /// Configuration block to enable cross-region routing for bedrock guardrails. See `crossRegionConfig` Block for more information. See [available Regions](https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails-cross-region-support.html).
  final pulumi.Input<GuardrailCrossRegionConfig?>? crossRegionConfig,

  /// Description of the guardrail or its version.
  final pulumi.Input<String?>? description,

  /// ARN of the Guardrail.
  final pulumi.Input<String?>? guardrailArn,

  /// ID of the Guardrail.
  final pulumi.Input<String?>? guardrailId,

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

  /// Status of the Bedrock Guardrail.
  final pulumi.Input<String?>? status,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<GuardrailTimeouts?>? timeouts,

  /// Topic policy config for a guardrail. See `topicPolicyConfig` Block for more information.
  final pulumi.Input<GuardrailTopicPolicyConfig?>? topicPolicyConfig,

  /// Date and time that the Guardrail was last updated, in RFC3339 format.
  final pulumi.Input<String?>? updatedAt,

  /// Version of the Guardrail.
  final pulumi.Input<String?>? version,

  /// Word policy config for a guardrail. See `wordPolicyConfig` Block for more information.
  final pulumi.Input<GuardrailWordPolicyConfig?>? wordPolicyConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockedInputMessaging': ?blockedInputMessaging,
      'blockedOutputsMessaging': ?blockedOutputsMessaging,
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
      'createdAt': ?createdAt,
      'crossRegionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailCrossRegionConfig,
            Map<String, dynamic>
          >(crossRegionConfig, (value) => value.toMap()),
      'description': ?description,
      'guardrailArn': ?guardrailArn,
      'guardrailId': ?guardrailId,
      'kmsKeyArn': ?kmsKeyArn,
      'name': ?name,
      'region': ?region,
      'sensitiveInformationPolicyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailSensitiveInformationPolicyConfig,
            Map<String, dynamic>
          >(sensitiveInformationPolicyConfig, (value) => value.toMap()),
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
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
      'updatedAt': ?updatedAt,
      'version': ?version,
      'wordPolicyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailWordPolicyConfig,
            Map<String, dynamic>
          >(wordPolicyConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockedInputMessaging: pulumi.decodeOptionalInput(
        map['blockedInputMessaging'],
        pulumi.decodeString,
      ),
      blockedOutputsMessaging: pulumi.decodeOptionalInput(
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
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      crossRegionConfig: pulumi.decodeOptionalObjectInput(
        map['crossRegionConfig'],
        GuardrailCrossRegionConfig.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      guardrailArn: pulumi.decodeOptionalInput(
        map['guardrailArn'],
        pulumi.decodeString,
      ),
      guardrailId: pulumi.decodeOptionalInput(
        map['guardrailId'],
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
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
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
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      wordPolicyConfig: pulumi.decodeOptionalObjectInput(
        map['wordPolicyConfig'],
        GuardrailWordPolicyConfig.fromMap,
      ),
    );
  }
}
