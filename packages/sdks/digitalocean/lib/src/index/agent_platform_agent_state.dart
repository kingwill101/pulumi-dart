// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_platform_agent_agent_guardrail.dart';
import 'agent_platform_agent_anthropic_api_key.dart';
import 'agent_platform_agent_api_key.dart';
import 'agent_platform_agent_api_key_info.dart';
import 'agent_platform_agent_chatbot.dart';
import 'agent_platform_agent_chatbot_identifier.dart';
import 'agent_platform_agent_child_agent.dart';
import 'agent_platform_agent_deployment.dart';
import 'agent_platform_agent_function.dart';
import 'agent_platform_agent_knowledge_base.dart';
import 'agent_platform_agent_model.dart';
import 'agent_platform_agent_open_ai_api_key.dart';
import 'agent_platform_agent_parent_agent.dart';
import 'agent_platform_agent_template.dart';

/// Input properties used for looking up and filtering AgentPlatformAgent resources.
class const AgentPlatformAgentState({
  /// AgentGuardrail represents a Guardrail attached to Gen AI Agent
  final pulumi.Input<List<AgentPlatformAgentAgentGuardrail>?>? agentGuardrails,

  /// Anthropic API Key information
  final pulumi.Input<List<AgentPlatformAgentAnthropicApiKey>?>?
  anthropicApiKeys,

  /// Optional Anthropic API key ID to use with Anthropic models
  final pulumi.Input<String?>? anthropicKeyUuid,

  /// List of API Key Infos
  final pulumi.Input<List<AgentPlatformAgentApiKeyInfo>?>? apiKeyInfos,

  /// List of API Keys
  final pulumi.Input<List<AgentPlatformAgentApiKey>?>? apiKeys,

  /// List of Chatbot Identifiers
  final pulumi.Input<List<AgentPlatformAgentChatbotIdentifier>?>?
  chatbotIdentifiers,

  /// ChatBot configuration
  final pulumi.Input<List<AgentPlatformAgentChatbot>?>? chatbots,

  /// List of child agents
  final pulumi.Input<List<AgentPlatformAgentChildAgent>?>? childAgents,

  /// Timestamp when the Agent was created
  final pulumi.Input<String?>? createdAt,

  /// List of API Key Infos
  final pulumi.Input<List<AgentPlatformAgentDeployment>?>? deployments,

  /// Description for the Agent
  final pulumi.Input<String?>? description,

  /// List of Functions
  final pulumi.Input<List<AgentPlatformAgentFunction>?>? functions,

  /// If case condition
  final pulumi.Input<String?>? ifCase,

  /// Instruction for the Agent
  final pulumi.Input<String?>? instruction,

  /// K value
  final pulumi.Input<int?>? k,

  /// Ids of the knowledge base(s) to attach to the agent
  final pulumi.Input<List<String>?>? knowledgeBaseUuids,

  /// List of Knowledge Bases
  final pulumi.Input<List<AgentPlatformAgentKnowledgeBase>?>? knowledgeBases,

  /// Maximum tokens allowed
  final pulumi.Input<int?>? maxTokens,

  /// Model UUID of the Agent
  final pulumi.Input<String?>? modelUuid,

  /// Model of the Agent
  final pulumi.Input<List<AgentPlatformAgentModel>?>? models,

  /// Name of the Agent
  final pulumi.Input<String?>? name,

  /// OpenAI API Key information
  final pulumi.Input<List<AgentPlatformAgentOpenAiApiKey>?>? openAiApiKeys,

  /// Optional OpenAI API key ID to use with OpenAI models
  final pulumi.Input<String?>? openAiKeyUuid,

  /// List of child agents
  final pulumi.Input<List<AgentPlatformAgentParentAgent>?>? parentAgents,

  /// Project ID of the Agent
  final pulumi.Input<String?>? projectId,

  /// Indicates if the agent should provide citations in responses
  final pulumi.Input<bool?>? provideCitations,

  /// Region where the Agent is deployed
  final pulumi.Input<String?>? region,

  /// Retrieval method used
  final pulumi.Input<String?>? retrievalMethod,

  /// Timestamp when the route was created
  final pulumi.Input<String?>? routeCreatedAt,

  /// User who created the route
  final pulumi.Input<String?>? routeCreatedBy,

  /// Route name
  final pulumi.Input<String?>? routeName,

  /// Route UUID
  final pulumi.Input<String?>? routeUuid,

  /// List of Tags
  final pulumi.Input<List<String>?>? tags,

  /// Agent temperature setting
  final pulumi.Input<double?>? temperature,

  /// Agent Template
  final pulumi.Input<List<AgentPlatformAgentTemplate>?>? templates,

  /// Top P sampling parameter
  final pulumi.Input<double?>? topP,

  /// Timestamp when the Agent was updated
  final pulumi.Input<String?>? updatedAt,

  /// URL for the Agent
  final pulumi.Input<String?>? url,

  /// User ID linked with the Agent
  final pulumi.Input<String?>? userId,

  /// Identifier for the workspace
  final pulumi.Input<String?>? workspaceUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentGuardrails':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentAgentGuardrail>,
            List<Map<String, dynamic>>
          >(
            agentGuardrails,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentAgentGuardrail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'anthropicApiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentAnthropicApiKey>,
            List<Map<String, dynamic>>
          >(
            anthropicApiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentAnthropicApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'anthropicKeyUuid': ?anthropicKeyUuid,
      'apiKeyInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentApiKeyInfo>,
            List<Map<String, dynamic>>
          >(
            apiKeyInfos,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentApiKeyInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentApiKey>,
            List<Map<String, dynamic>>
          >(
            apiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbotIdentifiers':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentChatbotIdentifier>,
            List<Map<String, dynamic>>
          >(
            chatbotIdentifiers,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentChatbotIdentifier,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbots':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentChatbot>,
            List<Map<String, dynamic>>
          >(
            chatbots,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentChatbot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'childAgents':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentChildAgent>,
            List<Map<String, dynamic>>
          >(
            childAgents,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentChildAgent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createdAt': ?createdAt,
      'deployments':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentDeployment>,
            List<Map<String, dynamic>>
          >(
            deployments,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentDeployment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'functions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentFunction>,
            List<Map<String, dynamic>>
          >(
            functions,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentFunction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ifCase': ?ifCase,
      'instruction': ?instruction,
      'k': ?k,
      'knowledgeBaseUuids': ?knowledgeBaseUuids,
      'knowledgeBases':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentKnowledgeBase>,
            List<Map<String, dynamic>>
          >(
            knowledgeBases,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentKnowledgeBase,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxTokens': ?maxTokens,
      'modelUuid': ?modelUuid,
      'models':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentModel>,
            List<Map<String, dynamic>>
          >(
            models,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentModel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'openAiApiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentOpenAiApiKey>,
            List<Map<String, dynamic>>
          >(
            openAiApiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentOpenAiApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'openAiKeyUuid': ?openAiKeyUuid,
      'parentAgents':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentParentAgent>,
            List<Map<String, dynamic>>
          >(
            parentAgents,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentParentAgent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'projectId': ?projectId,
      'provideCitations': ?provideCitations,
      'region': ?region,
      'retrievalMethod': ?retrievalMethod,
      'routeCreatedAt': ?routeCreatedAt,
      'routeCreatedBy': ?routeCreatedBy,
      'routeName': ?routeName,
      'routeUuid': ?routeUuid,
      'tags': ?tags,
      'temperature': ?temperature,
      'templates':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentTemplate>,
            List<Map<String, dynamic>>
          >(
            templates,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentTemplate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'topP': ?topP,
      'updatedAt': ?updatedAt,
      'url': ?url,
      'userId': ?userId,
      'workspaceUuid': ?workspaceUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentGuardrails: pulumi.decodeOptionalInput(
        map['agentGuardrails'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentAgentGuardrail.fromMap,
        ),
      ),
      anthropicApiKeys: pulumi.decodeOptionalInput(
        map['anthropicApiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentAnthropicApiKey.fromMap,
        ),
      ),
      anthropicKeyUuid: pulumi.decodeOptionalInput(
        map['anthropicKeyUuid'],
        pulumi.decodeString,
      ),
      apiKeyInfos: pulumi.decodeOptionalInput(
        map['apiKeyInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentApiKeyInfo.fromMap,
        ),
      ),
      apiKeys: pulumi.decodeOptionalInput(
        map['apiKeys'],
        (value) =>
            pulumi.decodeObjectList(value, AgentPlatformAgentApiKey.fromMap),
      ),
      chatbotIdentifiers: pulumi.decodeOptionalInput(
        map['chatbotIdentifiers'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentChatbotIdentifier.fromMap,
        ),
      ),
      chatbots: pulumi.decodeOptionalInput(
        map['chatbots'],
        (value) =>
            pulumi.decodeObjectList(value, AgentPlatformAgentChatbot.fromMap),
      ),
      childAgents: pulumi.decodeOptionalInput(
        map['childAgents'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentChildAgent.fromMap,
        ),
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      deployments: pulumi.decodeOptionalInput(
        map['deployments'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentDeployment.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      functions: pulumi.decodeOptionalInput(
        map['functions'],
        (value) =>
            pulumi.decodeObjectList(value, AgentPlatformAgentFunction.fromMap),
      ),
      ifCase: pulumi.decodeOptionalInput(map['ifCase'], pulumi.decodeString),
      instruction: pulumi.decodeOptionalInput(
        map['instruction'],
        pulumi.decodeString,
      ),
      k: pulumi.decodeOptionalInput(map['k'], pulumi.decodeInt),
      knowledgeBaseUuids: pulumi.decodeOptionalInput(
        map['knowledgeBaseUuids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      knowledgeBases: pulumi.decodeOptionalInput(
        map['knowledgeBases'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentKnowledgeBase.fromMap,
        ),
      ),
      maxTokens: pulumi.decodeOptionalInput(map['maxTokens'], pulumi.decodeInt),
      modelUuid: pulumi.decodeOptionalInput(
        map['modelUuid'],
        pulumi.decodeString,
      ),
      models: pulumi.decodeOptionalInput(
        map['models'],
        (value) =>
            pulumi.decodeObjectList(value, AgentPlatformAgentModel.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      openAiApiKeys: pulumi.decodeOptionalInput(
        map['openAiApiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentOpenAiApiKey.fromMap,
        ),
      ),
      openAiKeyUuid: pulumi.decodeOptionalInput(
        map['openAiKeyUuid'],
        pulumi.decodeString,
      ),
      parentAgents: pulumi.decodeOptionalInput(
        map['parentAgents'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentParentAgent.fromMap,
        ),
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      provideCitations: pulumi.decodeOptionalInput(
        map['provideCitations'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      retrievalMethod: pulumi.decodeOptionalInput(
        map['retrievalMethod'],
        pulumi.decodeString,
      ),
      routeCreatedAt: pulumi.decodeOptionalInput(
        map['routeCreatedAt'],
        pulumi.decodeString,
      ),
      routeCreatedBy: pulumi.decodeOptionalInput(
        map['routeCreatedBy'],
        pulumi.decodeString,
      ),
      routeName: pulumi.decodeOptionalInput(
        map['routeName'],
        pulumi.decodeString,
      ),
      routeUuid: pulumi.decodeOptionalInput(
        map['routeUuid'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      temperature: pulumi.decodeOptionalInput(
        map['temperature'],
        pulumi.decodeNumber,
      ),
      templates: pulumi.decodeOptionalInput(
        map['templates'],
        (value) =>
            pulumi.decodeObjectList(value, AgentPlatformAgentTemplate.fromMap),
      ),
      topP: pulumi.decodeOptionalInput(map['topP'], pulumi.decodeNumber),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
      workspaceUuid: pulumi.decodeOptionalInput(
        map['workspaceUuid'],
        pulumi.decodeString,
      ),
    );
  }
}
