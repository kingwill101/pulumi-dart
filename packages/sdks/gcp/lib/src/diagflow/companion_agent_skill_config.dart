// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'companion_agent_skill_config_guidance_skill_config.dart';

class const CompanionAgentSkillConfig({
  /// Guidance skill configuration.
  /// Structure is documented below.
  final pulumi.Input<CompanionAgentSkillConfigGuidanceSkillConfig?>?
  guidanceSkillConfig,

  /// The event that should trigger the skill.
  /// Possible values are: `END_OF_UTTERANCE`, `CUSTOMER_MESSAGE`, `AGENT_MESSAGE`.
  final pulumi.Input<String?>? skillTriggeringEvent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'guidanceSkillConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CompanionAgentSkillConfigGuidanceSkillConfig,
            Map<String, dynamic>
          >(guidanceSkillConfig, (value) => value.toMap()),
      'skillTriggeringEvent': ?skillTriggeringEvent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      guidanceSkillConfig: pulumi.decodeOptionalObjectInput(
        map['guidanceSkillConfig'],
        CompanionAgentSkillConfigGuidanceSkillConfig.fromMap,
      ),
      skillTriggeringEvent: pulumi.decodeOptionalInput(
        map['skillTriggeringEvent'],
        pulumi.decodeString,
      ),
    );
  }
}
