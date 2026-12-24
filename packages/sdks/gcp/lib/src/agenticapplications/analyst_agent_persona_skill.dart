// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analyst_agent_persona_skill_reference.dart';

class const AnalystAgentPersonaSkill({
  /// The markdown text content of the skill.
  required final pulumi.Input<String> content,

  /// The description of the skill.
  final pulumi.Input<String?>? description,

  /// References for the skill.
  final pulumi.Input<List<AnalystAgentPersonaSkillReference>?>? references,

  /// The identifier of the skill. Use a descriptive string that reflects the
  /// skill's function.
  required final pulumi.Input<String> skillId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': content,
      'description': ?description,
      'references':
          ?pulumi.Input.mapOptionalInputValue<
            List<AnalystAgentPersonaSkillReference>,
            List<Map<String, dynamic>>
          >(
            references,
            (value) =>
                pulumi.Input.encodeList<
                  AnalystAgentPersonaSkillReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'skillId': skillId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      references: pulumi.decodeOptionalInput(
        map['references'],
        (value) => pulumi.decodeObjectList(
          value,
          AnalystAgentPersonaSkillReference.fromMap,
        ),
      ),
      skillId: pulumi.decodeInput(map['skillId'], pulumi.decodeString),
    );
  }
}
