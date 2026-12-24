// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_platform_agent_parent_agent_anthropic_api_key.dart';
import 'agent_platform_agent_parent_agent_api_key.dart';
import 'agent_platform_agent_parent_agent_api_key_info.dart';
import 'agent_platform_agent_parent_agent_chatbot.dart';
import 'agent_platform_agent_parent_agent_chatbot_identifier.dart';
import 'agent_platform_agent_parent_agent_deployment.dart';

class const AgentPlatformAgentParentAgent({
  /// ID of the child agent
  final pulumi.Input<String?>? agentId,

  /// Anthropic API Key information
  final pulumi.Input<List<AgentPlatformAgentParentAgentAnthropicApiKey>?>?
  anthropicApiKeys,

  /// List of API Key Infos
  final pulumi.Input<List<AgentPlatformAgentParentAgentApiKeyInfo>?>?
  apiKeyInfos,

  /// List of API Keys
  final pulumi.Input<List<AgentPlatformAgentParentAgentApiKey>?>? apiKeys,

  /// List of Chatbot Identifiers
  final pulumi.Input<List<AgentPlatformAgentParentAgentChatbotIdentifier>?>?
  chatbotIdentifiers,

  /// ChatBot configuration
  final pulumi.Input<List<AgentPlatformAgentParentAgentChatbot>?>? chatbots,

  /// List of API Key Infos
  final pulumi.Input<List<AgentPlatformAgentParentAgentDeployment>?>?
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
            List<AgentPlatformAgentParentAgentAnthropicApiKey>,
            List<Map<String, dynamic>>
          >(
            anthropicApiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentParentAgentAnthropicApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeyInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentParentAgentApiKeyInfo>,
            List<Map<String, dynamic>>
          >(
            apiKeyInfos,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentParentAgentApiKeyInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentParentAgentApiKey>,
            List<Map<String, dynamic>>
          >(
            apiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentParentAgentApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbotIdentifiers':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentParentAgentChatbotIdentifier>,
            List<Map<String, dynamic>>
          >(
            chatbotIdentifiers,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentParentAgentChatbotIdentifier,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbots':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentParentAgentChatbot>,
            List<Map<String, dynamic>>
          >(
            chatbots,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentParentAgentChatbot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deployments':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentParentAgentDeployment>,
            List<Map<String, dynamic>>
          >(
            deployments,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentParentAgentDeployment,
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
          AgentPlatformAgentParentAgentAnthropicApiKey.fromMap,
        ),
      ),
      apiKeyInfos: pulumi.decodeOptionalInput(
        map['apiKeyInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentParentAgentApiKeyInfo.fromMap,
        ),
      ),
      apiKeys: pulumi.decodeOptionalInput(
        map['apiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentParentAgentApiKey.fromMap,
        ),
      ),
      chatbotIdentifiers: pulumi.decodeOptionalInput(
        map['chatbotIdentifiers'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentParentAgentChatbotIdentifier.fromMap,
        ),
      ),
      chatbots: pulumi.decodeOptionalInput(
        map['chatbots'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentParentAgentChatbot.fromMap,
        ),
      ),
      deployments: pulumi.decodeOptionalInput(
        map['deployments'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentParentAgentDeployment.fromMap,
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
