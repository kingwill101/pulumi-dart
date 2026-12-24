// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_prompt_variant.dart';

/// {@template pulumi_bedrock_agent_prompt_agent_prompt_args_doc}
/// The set of arguments for AgentPrompt.
/// {@endtemplate}
/// {@macro pulumi_bedrock_agent_prompt_agent_prompt_args_doc}
class const AgentPromptArgs({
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

  /// List of objects, each containing details about a variant of the prompt. See `variant` Block for more information.
  final pulumi.Input<List<AgentPromptVariant>?>? variants,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerEncryptionKeyArn': ?customerEncryptionKeyArn,
      'defaultVariant': ?defaultVariant,
      'description': ?description,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      variants: pulumi.decodeOptionalInput(
        map['variants'],
        (value) => pulumi.decodeObjectList(value, AgentPromptVariant.fromMap),
      ),
    );
  }
}
