// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conversation_profile_human_agent_handoff_config_live_person_config.dart';

class const ConversationProfileHumanAgentHandoffConfig({
  /// Config for using LivePerson.
  /// Structure is documented below.
  final pulumi.Input<
    ConversationProfileHumanAgentHandoffConfigLivePersonConfig?
  >?
  livePersonConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'livePersonConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileHumanAgentHandoffConfigLivePersonConfig,
            Map<String, dynamic>
          >(livePersonConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      livePersonConfig: pulumi.decodeOptionalObjectInput(
        map['livePersonConfig'],
        ConversationProfileHumanAgentHandoffConfigLivePersonConfig.fromMap,
      ),
    );
  }
}
