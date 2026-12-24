// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_prompt_variant.dart';

/// Input properties used for looking up and filtering AgentPrompt resources.
class const AgentPromptState({
  /// ARN of the prompt.
  final pulumi.Input<String?>? arn,

  /// Time at which the prompt was created.
  final pulumi.Input<String?>? createdAt,

  /// ARN of the KMS key that you encrypted the prompt with.
  final pulumi.Input<String?>? customerEncryptionKeyArn,

  /// Name of the default variant for your prompt.
  final pulumi.Input<String?>? defaultVariant,

  /// Description of the prompt.
  final pulumi.Input<String?>? description,

  /// Name of the prompt.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Time at which the prompt was last updated.
  final pulumi.Input<String?>? updatedAt,

  /// List of objects, each containing details about a variant of the prompt. See `variant` Block for more information.
  final pulumi.Input<List<AgentPromptVariant>?>? variants,

  /// Version of the prompt. When you create a prompt, the version created is the `DRAFT` version.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdAt': ?createdAt,
      'customerEncryptionKeyArn': ?customerEncryptionKeyArn,
      'defaultVariant': ?defaultVariant,
      'description': ?description,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'updatedAt': ?updatedAt,
      'variants':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPromptVariant>,
            List<Map<String, dynamic>>
          >(
            variants,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPromptVariant,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      customerEncryptionKeyArn: pulumi.decodeOptionalInput(
        map['customerEncryptionKeyArn'],
        pulumi.decodeString,
      ),
      defaultVariant: pulumi.decodeOptionalInput(
        map['defaultVariant'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      variants: pulumi.decodeOptionalInput(
        map['variants'],
        (value) => pulumi.decodeObjectList(value, AgentPromptVariant.fromMap),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
