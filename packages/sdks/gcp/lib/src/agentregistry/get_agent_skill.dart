// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAgentSkill({
  /// A more detailed description of the skill.
  required final pulumi.Input<String> description,

  /// Example prompts or scenarios that this skill can handle. Provides a hint to the client on how to use the skill. Example: [["I need a recipe for bread"]]
  required final pulumi.Input<List<String>> examples,

  /// A unique identifier for the Agent's skill.
  required final pulumi.Input<String> id,

  /// A human readable name for the Agent's skill.
  required final pulumi.Input<String> name,

  /// A set of keywords describing the skills.  Example:  [["cooking", "customer support", "billing"]]
  required final pulumi.Input<List<String>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'examples': examples,
      'id': id,
      'name': name,
      'tags': tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      examples: pulumi.decodeInput(
        map['examples'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
