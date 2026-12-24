// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_platform_agent_child_agent_anthropic_api_key.dart';
import 'agent_platform_agent_child_agent_api_key.dart';
import 'agent_platform_agent_child_agent_api_key_info.dart';
import 'agent_platform_agent_child_agent_chatbot.dart';
import 'agent_platform_agent_child_agent_chatbot_identifier.dart';
import 'agent_platform_agent_child_agent_deployment.dart';

class const AgentPlatformAgentChildAgent({
  /// ID of the child agent
  final pulumi.Input<String?>? agentId,

  /// Anthropic API Key information
  final pulumi.Input<List<AgentPlatformAgentChildAgentAnthropicApiKey>?>?
  anthropicApiKeys,

  /// List of API Key Infos
  final pulumi.Input<List<AgentPlatformAgentChildAgentApiKeyInfo>?>?
  apiKeyInfos,

  /// List of API Keys
  final pulumi.Input<List<AgentPlatformAgentChildAgentApiKey>?>? apiKeys,

  /// List of Chatbot Identifiers
  final pulumi.Input<List<AgentPlatformAgentChildAgentChatbotIdentifier>?>?
  chatbotIdentifiers,

  /// ChatBot configuration
  final pulumi.Input<List<AgentPlatformAgentChildAgentChatbot>?>? chatbots,

  /// List of API Key Infos
  final pulumi.Input<List<AgentPlatformAgentChildAgentDeployment>?>?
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
      'agentId': ?agentId,
      'anthropicApiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentChildAgentAnthropicApiKey>,
            List<Map<String, dynamic>>
          >(
            anthropicApiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentChildAgentAnthropicApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeyInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentChildAgentApiKeyInfo>,
            List<Map<String, dynamic>>
          >(
            apiKeyInfos,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentChildAgentApiKeyInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentChildAgentApiKey>,
            List<Map<String, dynamic>>
          >(
            apiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentChildAgentApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbotIdentifiers':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentChildAgentChatbotIdentifier>,
            List<Map<String, dynamic>>
          >(
            chatbotIdentifiers,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentChildAgentChatbotIdentifier,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbots':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentChildAgentChatbot>,
            List<Map<String, dynamic>>
          >(
            chatbots,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentChildAgentChatbot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deployments':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentChildAgentDeployment>,
            List<Map<String, dynamic>>
          >(
            deployments,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentChildAgentDeployment,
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
      agentId: pulumi.decodeOptionalInput(map['agentId'], pulumi.decodeString),
      anthropicApiKeys: pulumi.decodeOptionalInput(
        map['anthropicApiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentChildAgentAnthropicApiKey.fromMap,
        ),
      ),
      apiKeyInfos: pulumi.decodeOptionalInput(
        map['apiKeyInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentChildAgentApiKeyInfo.fromMap,
        ),
      ),
      apiKeys: pulumi.decodeOptionalInput(
        map['apiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentChildAgentApiKey.fromMap,
        ),
      ),
      chatbotIdentifiers: pulumi.decodeOptionalInput(
        map['chatbotIdentifiers'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentChildAgentChatbotIdentifier.fromMap,
        ),
      ),
      chatbots: pulumi.decodeOptionalInput(
        map['chatbots'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentChildAgentChatbot.fromMap,
        ),
      ),
      deployments: pulumi.decodeOptionalInput(
        map['deployments'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentChildAgentDeployment.fromMap,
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
