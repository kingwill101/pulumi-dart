// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_agent_parent_agent_anthropic_api_key.dart';
import 'get_agent_platform_agent_parent_agent_api_key.dart';
import 'get_agent_platform_agent_parent_agent_api_key_info.dart';
import 'get_agent_platform_agent_parent_agent_chatbot.dart';
import 'get_agent_platform_agent_parent_agent_chatbot_identifier.dart';
import 'get_agent_platform_agent_parent_agent_deployment.dart';

class const GetAgentPlatformAgentParentAgent({
  /// ID of the child agent
  required final pulumi.Input<String> agentId,

  /// Anthropic API Key information
  final pulumi.Input<List<GetAgentPlatformAgentParentAgentAnthropicApiKey>?>?
  anthropicApiKeys,

  /// List of API Key Infos
  final pulumi.Input<List<GetAgentPlatformAgentParentAgentApiKeyInfo>?>?
  apiKeyInfos,

  /// List of API Keys
  final pulumi.Input<List<GetAgentPlatformAgentParentAgentApiKey>?>? apiKeys,

  /// List of Chatbot Identifiers
  final pulumi.Input<List<GetAgentPlatformAgentParentAgentChatbotIdentifier>?>?
  chatbotIdentifiers,

  /// ChatBot configuration
  final pulumi.Input<List<GetAgentPlatformAgentParentAgentChatbot>?>? chatbots,

  /// List of API Key Infos
  final pulumi.Input<List<GetAgentPlatformAgentParentAgentDeployment>?>?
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
            List<GetAgentPlatformAgentParentAgentAnthropicApiKey>,
            List<Map<String, dynamic>>
          >(
            anthropicApiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentParentAgentAnthropicApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeyInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentParentAgentApiKeyInfo>,
            List<Map<String, dynamic>>
          >(
            apiKeyInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentParentAgentApiKeyInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentParentAgentApiKey>,
            List<Map<String, dynamic>>
          >(
            apiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentParentAgentApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbotIdentifiers':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentParentAgentChatbotIdentifier>,
            List<Map<String, dynamic>>
          >(
            chatbotIdentifiers,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentParentAgentChatbotIdentifier,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbots':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentParentAgentChatbot>,
            List<Map<String, dynamic>>
          >(
            chatbots,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentParentAgentChatbot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deployments':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentParentAgentDeployment>,
            List<Map<String, dynamic>>
          >(
            deployments,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentParentAgentDeployment,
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
          GetAgentPlatformAgentParentAgentAnthropicApiKey.fromMap,
        ),
      ),
      apiKeyInfos: pulumi.decodeOptionalInput(
        map['apiKeyInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentParentAgentApiKeyInfo.fromMap,
        ),
      ),
      apiKeys: pulumi.decodeOptionalInput(
        map['apiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentParentAgentApiKey.fromMap,
        ),
      ),
      chatbotIdentifiers: pulumi.decodeOptionalInput(
        map['chatbotIdentifiers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentParentAgentChatbotIdentifier.fromMap,
        ),
      ),
      chatbots: pulumi.decodeOptionalInput(
        map['chatbots'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentParentAgentChatbot.fromMap,
        ),
      ),
      deployments: pulumi.decodeOptionalInput(
        map['deployments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentParentAgentDeployment.fromMap,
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
