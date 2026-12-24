// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_agents_by_openai_api_key_agent_parent_agent_anthropic_api_key.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_parent_agent_api_key.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_parent_agent_api_key_info.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_parent_agent_chatbot.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_parent_agent_chatbot_identifier.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_parent_agent_deployment.dart';

class const GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgent({
  /// ID of the child agent
  required final pulumi.Input<String> agentId,

  /// Anthropic API Key information
  final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentAnthropicApiKey>?
  >?
  anthropicApiKeys,

  /// List of API Key Infos
  final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentApiKeyInfo>?
  >?
  apiKeyInfos,

  /// List of API Keys
  final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentApiKey>?
  >?
  apiKeys,

  /// List of Chatbot Identifiers
  final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentChatbotIdentifier>?
  >?
  chatbotIdentifiers,

  /// ChatBot configuration
  final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentChatbot>?
  >?
  chatbots,

  /// List of API Key Infos
  final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentDeployment>?
  >?
  deployments,

  /// Description for the Agent
  final pulumi.Input<String?>? description,

  /// Instruction for the Agent
  required final pulumi.Input<String> instruction,

  /// Model UUID of the Agent
  required final pulumi.Input<String> modelUuid,

  /// Name of the Agent
  required final pulumi.Input<String> name,

  /// Project ID of the Agent
  required final pulumi.Input<String> projectId,

  /// Region where the Agent is deployed
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': agentId,
      'anthropicApiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentAnthropicApiKey
            >,
            List<Map<String, dynamic>>
          >(
            anthropicApiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentAnthropicApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeyInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentApiKeyInfo
            >,
            List<Map<String, dynamic>>
          >(
            apiKeyInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentApiKeyInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentApiKey>,
            List<Map<String, dynamic>>
          >(
            apiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbotIdentifiers':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentChatbotIdentifier
            >,
            List<Map<String, dynamic>>
          >(
            chatbotIdentifiers,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentChatbotIdentifier,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbots':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentChatbot>,
            List<Map<String, dynamic>>
          >(
            chatbots,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentChatbot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deployments':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentDeployment
            >,
            List<Map<String, dynamic>>
          >(
            deployments,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentDeployment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'instruction': instruction,
      'modelUuid': modelUuid,
      'name': name,
      'projectId': projectId,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentId: pulumi.decodeInput(map['agentId'], pulumi.decodeString),
      anthropicApiKeys: pulumi.decodeOptionalInput(
        map['anthropicApiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentAnthropicApiKey
              .fromMap,
        ),
      ),
      apiKeyInfos: pulumi.decodeOptionalInput(
        map['apiKeyInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentApiKeyInfo
              .fromMap,
        ),
      ),
      apiKeys: pulumi.decodeOptionalInput(
        map['apiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentApiKey.fromMap,
        ),
      ),
      chatbotIdentifiers: pulumi.decodeOptionalInput(
        map['chatbotIdentifiers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentChatbotIdentifier
              .fromMap,
        ),
      ),
      chatbots: pulumi.decodeOptionalInput(
        map['chatbots'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentChatbot.fromMap,
        ),
      ),
      deployments: pulumi.decodeOptionalInput(
        map['deployments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentDeployment
              .fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      instruction: pulumi.decodeInput(map['instruction'], pulumi.decodeString),
      modelUuid: pulumi.decodeInput(map['modelUuid'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
