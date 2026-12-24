// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'chat_engine_chat_engine_config_agent_creation_config.dart';

class const ChatEngineChatEngineConfig({
  /// The configuration to generate the Dialogflow agent that is associated to this Engine.
  /// Exactly one of `agentCreationConfig` or `dialogflowAgentToLink` must be set.
  /// Structure is documented below.
  final pulumi.Input<ChatEngineChatEngineConfigAgentCreationConfig?>?
  agentCreationConfig,

  /// If the flag set to true, we allow the agent and engine are in
  /// different locations, otherwise the agent and engine are required to be
  /// in the same location. The flag is set to false by default.
  /// Note that the `allowCrossRegion` are one-time consumed by and passed
  /// to EngineService.CreateEngine. It means they cannot be retrieved using
  /// EngineService.GetEngine or EngineService.ListEngines API after engine
  /// creation.
  final pulumi.Input<bool?>? allowCrossRegion,

  /// The resource name of an existing Dialogflow agent to link to this Chat Engine. Format: `projects/&lt;Project_ID&gt;/locations/&lt;Location_ID&gt;/agents/&lt;Agent_ID&gt;`.
  /// Exactly one of `agentCreationConfig` or `dialogflowAgentToLink` must be set.
  final pulumi.Input<String?>? dialogflowAgentToLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentCreationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ChatEngineChatEngineConfigAgentCreationConfig,
            Map<String, dynamic>
          >(agentCreationConfig, (value) => value.toMap()),
      'allowCrossRegion': ?allowCrossRegion,
      'dialogflowAgentToLink': ?dialogflowAgentToLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentCreationConfig: pulumi.decodeOptionalObjectInput(
        map['agentCreationConfig'],
        ChatEngineChatEngineConfigAgentCreationConfig.fromMap,
      ),
      allowCrossRegion: pulumi.decodeOptionalInput(
        map['allowCrossRegion'],
        pulumi.decodeBool,
      ),
      dialogflowAgentToLink: pulumi.decodeOptionalInput(
        map['dialogflowAgentToLink'],
        pulumi.decodeString,
      ),
    );
  }
}
