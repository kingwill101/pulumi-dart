// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'companion_agent_skill_config_guidance_skill_config_guidance_instruction.dart';

class const CompanionAgentSkillConfigGuidanceSkillConfig({
  /// Customized instructions for guidance.
  /// Structure is documented below.
  final pulumi.Input<
    List<CompanionAgentSkillConfigGuidanceSkillConfigGuidanceInstruction>?
  >?
  guidanceInstructions,

  /// This is specific additional guidance that can be configured by the user.
  final pulumi.Input<String?>? overarchingGuidance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'guidanceInstructions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              CompanionAgentSkillConfigGuidanceSkillConfigGuidanceInstruction
            >,
            List<Map<String, dynamic>>
          >(
            guidanceInstructions,
            (value) =>
                pulumi.Input.encodeList<
                  CompanionAgentSkillConfigGuidanceSkillConfigGuidanceInstruction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'overarchingGuidance': ?overarchingGuidance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      guidanceInstructions: pulumi.decodeOptionalInput(
        map['guidanceInstructions'],
        (value) => pulumi.decodeObjectList(
          value,
          CompanionAgentSkillConfigGuidanceSkillConfigGuidanceInstruction
              .fromMap,
        ),
      ),
      overarchingGuidance: pulumi.decodeOptionalInput(
        map['overarchingGuidance'],
        pulumi.decodeString,
      ),
    );
  }
}
