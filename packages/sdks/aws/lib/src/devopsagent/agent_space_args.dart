// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devopsagent_agent_space_agent_space_args_doc}
/// The set of arguments for AgentSpace.
/// {@endtemplate}
/// {@macro pulumi_devopsagent_agent_space_agent_space_args_doc}
class const AgentSpaceArgs({
  /// Description of the Agent Space.
  final pulumi.Input<String?>? description,

  /// ARN of the AWS KMS key used to encrypt resources. Forces new resource.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Locale for the Agent Space, which determines the language used in agent responses (e.g., `en`).
  final pulumi.Input<String?>? locale,

  /// Name of the Agent Space.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'kmsKeyArn': ?kmsKeyArn,
      'locale': ?locale,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      locale: pulumi.decodeOptionalInput(map['locale'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
