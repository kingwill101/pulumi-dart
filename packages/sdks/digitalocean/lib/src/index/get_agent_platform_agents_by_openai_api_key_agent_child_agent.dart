// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_agents_by_openai_api_key_agent_child_agent_anthropic_api_key.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_child_agent_api_key.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_child_agent_api_key_info.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_child_agent_chatbot.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_child_agent_chatbot_identifier.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_child_agent_deployment.dart';

class const GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgent({
  /// ID of the child agent
  required final pulumi.Input<String> agentId,

  /// Anthropic API Key information
  final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentAnthropicApiKey>?
  >?
  anthropicApiKeys,

  /// List of API Key Infos
  final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentApiKeyInfo>?
  >?
  apiKeyInfos,

  /// List of API Keys
  final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentApiKey>?
  >?
  apiKeys,

  /// List of Chatbot Identifiers
  final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentChatbotIdentifier>?
  >?
  chatbotIdentifiers,

  /// ChatBot configuration
  final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentChatbot>?
  >?
  chatbots,

  /// List of API Key Infos
  final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentDeployment>?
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
              GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentAnthropicApiKey
            >,
            List<Map<String, dynamic>>
          >(
            anthropicApiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentAnthropicApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeyInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentApiKeyInfo>,
            List<Map<String, dynamic>>
          >(
            apiKeyInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentApiKeyInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentApiKey>,
            List<Map<String, dynamic>>
          >(
            apiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbotIdentifiers':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentChatbotIdentifier
            >,
            List<Map<String, dynamic>>
          >(
            chatbotIdentifiers,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentChatbotIdentifier,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbots':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentChatbot>,
            List<Map<String, dynamic>>
          >(
            chatbots,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentChatbot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deployments':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentDeployment>,
            List<Map<String, dynamic>>
          >(
            deployments,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentDeployment,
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
          GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentAnthropicApiKey
              .fromMap,
        ),
      ),
      apiKeyInfos: pulumi.decodeOptionalInput(
        map['apiKeyInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentApiKeyInfo.fromMap,
        ),
      ),
      apiKeys: pulumi.decodeOptionalInput(
        map['apiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentApiKey.fromMap,
        ),
      ),
      chatbotIdentifiers: pulumi.decodeOptionalInput(
        map['chatbotIdentifiers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentChatbotIdentifier
              .fromMap,
        ),
      ),
      chatbots: pulumi.decodeOptionalInput(
        map['chatbots'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentChatbot.fromMap,
        ),
      ),
      deployments: pulumi.decodeOptionalInput(
        map['deployments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgentDeployment.fromMap,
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
