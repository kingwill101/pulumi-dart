// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gradientai_agent_child_agent_anthropic_api_key.dart';
import 'gradientai_agent_child_agent_api_key.dart';
import 'gradientai_agent_child_agent_api_key_info.dart';
import 'gradientai_agent_child_agent_chatbot.dart';
import 'gradientai_agent_child_agent_chatbot_identifier.dart';
import 'gradientai_agent_child_agent_deployment.dart';

class const GradientaiAgentChildAgent({
  /// ID of the child agent
  final pulumi.Input<String?>? agentId,

  /// Anthropic API Key information
  final pulumi.Input<List<GradientaiAgentChildAgentAnthropicApiKey>?>?
  anthropicApiKeys,

  /// List of API Key Infos
  final pulumi.Input<List<GradientaiAgentChildAgentApiKeyInfo>?>? apiKeyInfos,

  /// List of API Keys
  final pulumi.Input<List<GradientaiAgentChildAgentApiKey>?>? apiKeys,

  /// List of Chatbot Identifiers
  final pulumi.Input<List<GradientaiAgentChildAgentChatbotIdentifier>?>?
  chatbotIdentifiers,

  /// ChatBot configuration
  final pulumi.Input<List<GradientaiAgentChildAgentChatbot>?>? chatbots,

  /// List of API Key Infos
  final pulumi.Input<List<GradientaiAgentChildAgentDeployment>?>? deployments,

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
            List<GradientaiAgentChildAgentAnthropicApiKey>,
            List<Map<String, dynamic>>
          >(
            anthropicApiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GradientaiAgentChildAgentAnthropicApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeyInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<GradientaiAgentChildAgentApiKeyInfo>,
            List<Map<String, dynamic>>
          >(
            apiKeyInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GradientaiAgentChildAgentApiKeyInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<GradientaiAgentChildAgentApiKey>,
            List<Map<String, dynamic>>
          >(
            apiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GradientaiAgentChildAgentApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbotIdentifiers':
          ?pulumi.Input.mapOptionalInputValue<
            List<GradientaiAgentChildAgentChatbotIdentifier>,
            List<Map<String, dynamic>>
          >(
            chatbotIdentifiers,
            (value) =>
                pulumi.Input.encodeList<
                  GradientaiAgentChildAgentChatbotIdentifier,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbots':
          ?pulumi.Input.mapOptionalInputValue<
            List<GradientaiAgentChildAgentChatbot>,
            List<Map<String, dynamic>>
          >(
            chatbots,
            (value) =>
                pulumi.Input.encodeList<
                  GradientaiAgentChildAgentChatbot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deployments':
          ?pulumi.Input.mapOptionalInputValue<
            List<GradientaiAgentChildAgentDeployment>,
            List<Map<String, dynamic>>
          >(
            deployments,
            (value) =>
                pulumi.Input.encodeList<
                  GradientaiAgentChildAgentDeployment,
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
          GradientaiAgentChildAgentAnthropicApiKey.fromMap,
        ),
      ),
      apiKeyInfos: pulumi.decodeOptionalInput(
        map['apiKeyInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GradientaiAgentChildAgentApiKeyInfo.fromMap,
        ),
      ),
      apiKeys: pulumi.decodeOptionalInput(
        map['apiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GradientaiAgentChildAgentApiKey.fromMap,
        ),
      ),
      chatbotIdentifiers: pulumi.decodeOptionalInput(
        map['chatbotIdentifiers'],
        (value) => pulumi.decodeObjectList(
          value,
          GradientaiAgentChildAgentChatbotIdentifier.fromMap,
        ),
      ),
      chatbots: pulumi.decodeOptionalInput(
        map['chatbots'],
        (value) => pulumi.decodeObjectList(
          value,
          GradientaiAgentChildAgentChatbot.fromMap,
        ),
      ),
      deployments: pulumi.decodeOptionalInput(
        map['deployments'],
        (value) => pulumi.decodeObjectList(
          value,
          GradientaiAgentChildAgentDeployment.fromMap,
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
