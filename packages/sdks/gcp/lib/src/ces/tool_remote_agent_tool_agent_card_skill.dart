// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ToolRemoteAgentToolAgentCardSkill({
  /// (Output)
  /// The description of the system tool.
  final pulumi.Input<String?>? description,

  /// (Output)
  /// Example prompts or scenarios that this skill can handle.
  final pulumi.Input<List<String>?>? examples,

  /// (Output)
  /// A unique identifier for the agent's skill.
  final pulumi.Input<String?>? id,

  /// (Output)
  /// The set of supported input media types for this skill, overriding the agent's
  /// defaults.
  final pulumi.Input<List<String>?>? inputModes,

  /// (Output)
  /// The name of the system tool.
  final pulumi.Input<String?>? name,

  /// (Output)
  /// The set of supported output media types for this skill, overriding the agent's
  /// defaults.
  final pulumi.Input<List<String>?>? outputModes,

  /// (Output)
  /// A set of keywords describing the skill's capabilities.
  final pulumi.Input<List<String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'examples': ?examples,
      'id': ?id,
      'inputModes': ?inputModes,
      'name': ?name,
      'outputModes': ?outputModes,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      examples: pulumi.decodeOptionalInput(
        map['examples'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      inputModes: pulumi.decodeOptionalInput(
        map['inputModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outputModes: pulumi.decodeOptionalInput(
        map['outputModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
