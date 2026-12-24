// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentRemoteA2aAgentA2aConfigAgentCardSkill({
  /// A detailed description of the skill.
  required final pulumi.Input<String> description,

  /// Example prompts or scenarios that this skill can handle.
  final pulumi.Input<List<String>?>? examples,

  /// A unique identifier for the agent's skill.
  required final pulumi.Input<String> id,

  /// The set of supported input media types for this skill, overriding the
  /// agent's defaults.
  final pulumi.Input<List<String>?>? inputModes,

  /// A human-readable name for the skill.
  required final pulumi.Input<String> name,

  /// The set of supported output media types for this skill, overriding the
  /// agent's defaults.
  final pulumi.Input<List<String>?>? outputModes,

  /// A set of keywords describing the skill's capabilities.
  required final pulumi.Input<List<String>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'examples': ?examples,
      'id': id,
      'inputModes': ?inputModes,
      'name': name,
      'outputModes': ?outputModes,
      'tags': tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      examples: pulumi.decodeOptionalInput(
        map['examples'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      inputModes: pulumi.decodeOptionalInput(
        map['inputModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      outputModes: pulumi.decodeOptionalInput(
        map['outputModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
