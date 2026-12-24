// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'companion_agent_skill_config_guidance_skill_config_guidance_instruction_action.dart';

class const CompanionAgentSkillConfigGuidanceSkillConfigGuidanceInstruction({
  /// The action items that can be processed.
  /// Structure is documented below.
  final pulumi.Input<
    List<CompanionAgentSkillConfigGuidanceSkillConfigGuidanceInstructionAction>?
  >?
  actions,

  /// The condition of the instruction.
  final pulumi.Input<String?>? condition,

  /// Whether to disable suggested reply generation for this instruction.
  final pulumi.Input<bool?>? disableSuggestedReply,

  /// The detailed description of this instruction.
  final pulumi.Input<String?>? displayDetails,

  /// Display name for the instruction.
  final pulumi.Input<String?>? displayName,

  /// Event that triggers the guidance instruction.
  /// Possible values are: `END_OF_UTTERANCE`, `CUSTOMER_MESSAGE`, `AGENT_MESSAGE`.
  final pulumi.Input<String?>? triggerEvent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              CompanionAgentSkillConfigGuidanceSkillConfigGuidanceInstructionAction
            >,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  CompanionAgentSkillConfigGuidanceSkillConfigGuidanceInstructionAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'condition': ?condition,
      'disableSuggestedReply': ?disableSuggestedReply,
      'displayDetails': ?displayDetails,
      'displayName': ?displayName,
      'triggerEvent': ?triggerEvent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          CompanionAgentSkillConfigGuidanceSkillConfigGuidanceInstructionAction
              .fromMap,
        ),
      ),
      condition: pulumi.decodeOptionalInput(
        map['condition'],
        pulumi.decodeString,
      ),
      disableSuggestedReply: pulumi.decodeOptionalInput(
        map['disableSuggestedReply'],
        pulumi.decodeBool,
      ),
      displayDetails: pulumi.decodeOptionalInput(
        map['displayDetails'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      triggerEvent: pulumi.decodeOptionalInput(
        map['triggerEvent'],
        pulumi.decodeString,
      ),
    );
  }
}
