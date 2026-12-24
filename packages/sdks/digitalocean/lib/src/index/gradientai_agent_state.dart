// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gradientai_agent_agent_guardrail.dart';
import 'gradientai_agent_anthropic_api_key.dart';
import 'gradientai_agent_api_key.dart';
import 'gradientai_agent_api_key_info.dart';
import 'gradientai_agent_chatbot.dart';
import 'gradientai_agent_chatbot_identifier.dart';
import 'gradientai_agent_child_agent.dart';
import 'gradientai_agent_deployment.dart';
import 'gradientai_agent_function.dart';
import 'gradientai_agent_knowledge_base.dart';
import 'gradientai_agent_model.dart';
import 'gradientai_agent_open_ai_api_key.dart';
import 'gradientai_agent_parent_agent.dart';
import 'gradientai_agent_template.dart';

/// Input properties used for looking up and filtering GradientaiAgent resources.
class const GradientaiAgentState({
  /// AgentGuardrail represents a Guardrail attached to Gen AI Agent
  final pulumi.Input<List<GradientaiAgentAgentGuardrail>?>? agentGuardrails,

  /// Anthropic API Key information
  final pulumi.Input<List<GradientaiAgentAnthropicApiKey>?>? anthropicApiKeys,

  /// Optional Anthropic API key ID to use with Anthropic models
  final pulumi.Input<String?>? anthropicKeyUuid,

  /// List of API Key Infos
  final pulumi.Input<List<GradientaiAgentApiKeyInfo>?>? apiKeyInfos,

  /// List of API Keys
  final pulumi.Input<List<GradientaiAgentApiKey>?>? apiKeys,

  /// List of Chatbot Identifiers
  final pulumi.Input<List<GradientaiAgentChatbotIdentifier>?>?
  chatbotIdentifiers,

  /// ChatBot configuration
  final pulumi.Input<List<GradientaiAgentChatbot>?>? chatbots,

  /// List of child agents
  final pulumi.Input<List<GradientaiAgentChildAgent>?>? childAgents,

  /// Timestamp when the Agent was created
  final pulumi.Input<String?>? createdAt,

  /// List of API Key Infos
  final pulumi.Input<List<GradientaiAgentDeployment>?>? deployments,

  /// Description for the Agent
  final pulumi.Input<String?>? description,

  /// List of Functions
  final pulumi.Input<List<GradientaiAgentFunction>?>? functions,

  /// If case condition
  final pulumi.Input<String?>? ifCase,

  /// Instruction for the Agent
  final pulumi.Input<String?>? instruction,

  /// K value
  final pulumi.Input<int?>? k,

  /// Ids of the knowledge base(s) to attach to the agent
  final pulumi.Input<List<String>?>? knowledgeBaseUuids,

  /// List of Knowledge Bases
  final pulumi.Input<List<GradientaiAgentKnowledgeBase>?>? knowledgeBases,

  /// Maximum tokens allowed
  final pulumi.Input<int?>? maxTokens,

  /// Model UUID of the Agent
  final pulumi.Input<String?>? modelUuid,

  /// Model of the Agent
  final pulumi.Input<List<GradientaiAgentModel>?>? models,

  /// Name of the Agent
  final pulumi.Input<String?>? name,

  /// OpenAI API Key information
  final pulumi.Input<List<GradientaiAgentOpenAiApiKey>?>? openAiApiKeys,

  /// Optional OpenAI API key ID to use with OpenAI models
  final pulumi.Input<String?>? openAiKeyUuid,

  /// List of child agents
  final pulumi.Input<List<GradientaiAgentParentAgent>?>? parentAgents,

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
  final pulumi.Input<List<GradientaiAgentTemplate>?>? templates,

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
            List<GradientaiAgentAgentGuardrail>,
            List<Map<String, dynamic>>
          >(
            agentGuardrails,
            (value) =>
                pulumi.Input.encodeList<
                  GradientaiAgentAgentGuardrail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'anthropicApiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<GradientaiAgentAnthropicApiKey>,
            List<Map<String, dynamic>>
          >(
            anthropicApiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GradientaiAgentAnthropicApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'anthropicKeyUuid': ?anthropicKeyUuid,
      'apiKeyInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<GradientaiAgentApiKeyInfo>,
            List<Map<String, dynamic>>
          >(
            apiKeyInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GradientaiAgentApiKeyInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<GradientaiAgentApiKey>,
            List<Map<String, dynamic>>
          >(
            apiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GradientaiAgentApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbotIdentifiers':
          ?pulumi.Input.mapOptionalInputValue<
            List<GradientaiAgentChatbotIdentifier>,
            List<Map<String, dynamic>>
          >(
            chatbotIdentifiers,
            (value) =>
                pulumi.Input.encodeList<
                  GradientaiAgentChatbotIdentifier,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbots':
          ?pulumi.Input.mapOptionalInputValue<
            List<GradientaiAgentChatbot>,
            List<Map<String, dynamic>>
          >(
            chatbots,
            (value) =>
                pulumi.Input.encodeList<
                  GradientaiAgentChatbot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'childAgents':
          ?pulumi.Input.mapOptionalInputValue<
            List<GradientaiAgentChildAgent>,
            List<Map<String, dynamic>>
          >(
            childAgents,
            (value) =>
                pulumi.Input.encodeList<
                  GradientaiAgentChildAgent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createdAt': ?createdAt,
      'deployments':
          ?pulumi.Input.mapOptionalInputValue<
            List<GradientaiAgentDeployment>,
            List<Map<String, dynamic>>
          >(
            deployments,
            (value) =>
                pulumi.Input.encodeList<
                  GradientaiAgentDeployment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'functions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GradientaiAgentFunction>,
            List<Map<String, dynamic>>
          >(
            functions,
            (value) =>
                pulumi.Input.encodeList<
                  GradientaiAgentFunction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ifCase': ?ifCase,
      'instruction': ?instruction,
      'k': ?k,
      'knowledgeBaseUuids': ?knowledgeBaseUuids,
      'knowledgeBases':
          ?pulumi.Input.mapOptionalInputValue<
            List<GradientaiAgentKnowledgeBase>,
            List<Map<String, dynamic>>
          >(
            knowledgeBases,
            (value) =>
                pulumi.Input.encodeList<
                  GradientaiAgentKnowledgeBase,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxTokens': ?maxTokens,
      'modelUuid': ?modelUuid,
      'models':
          ?pulumi.Input.mapOptionalInputValue<
            List<GradientaiAgentModel>,
            List<Map<String, dynamic>>
          >(
            models,
            (value) =>
                pulumi.Input.encodeList<
                  GradientaiAgentModel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'openAiApiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<GradientaiAgentOpenAiApiKey>,
            List<Map<String, dynamic>>
          >(
            openAiApiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GradientaiAgentOpenAiApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'openAiKeyUuid': ?openAiKeyUuid,
      'parentAgents':
          ?pulumi.Input.mapOptionalInputValue<
            List<GradientaiAgentParentAgent>,
            List<Map<String, dynamic>>
          >(
            parentAgents,
            (value) =>
                pulumi.Input.encodeList<
                  GradientaiAgentParentAgent,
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
            List<GradientaiAgentTemplate>,
            List<Map<String, dynamic>>
          >(
            templates,
            (value) =>
                pulumi.Input.encodeList<
                  GradientaiAgentTemplate,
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
          GradientaiAgentAgentGuardrail.fromMap,
        ),
      ),
      anthropicApiKeys: pulumi.decodeOptionalInput(
        map['anthropicApiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GradientaiAgentAnthropicApiKey.fromMap,
        ),
      ),
      anthropicKeyUuid: pulumi.decodeOptionalInput(
        map['anthropicKeyUuid'],
        pulumi.decodeString,
      ),
      apiKeyInfos: pulumi.decodeOptionalInput(
        map['apiKeyInfos'],
        (value) =>
            pulumi.decodeObjectList(value, GradientaiAgentApiKeyInfo.fromMap),
      ),
      apiKeys: pulumi.decodeOptionalInput(
        map['apiKeys'],
        (value) =>
            pulumi.decodeObjectList(value, GradientaiAgentApiKey.fromMap),
      ),
      chatbotIdentifiers: pulumi.decodeOptionalInput(
        map['chatbotIdentifiers'],
        (value) => pulumi.decodeObjectList(
          value,
          GradientaiAgentChatbotIdentifier.fromMap,
        ),
      ),
      chatbots: pulumi.decodeOptionalInput(
        map['chatbots'],
        (value) =>
            pulumi.decodeObjectList(value, GradientaiAgentChatbot.fromMap),
      ),
      childAgents: pulumi.decodeOptionalInput(
        map['childAgents'],
        (value) =>
            pulumi.decodeObjectList(value, GradientaiAgentChildAgent.fromMap),
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      deployments: pulumi.decodeOptionalInput(
        map['deployments'],
        (value) =>
            pulumi.decodeObjectList(value, GradientaiAgentDeployment.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      functions: pulumi.decodeOptionalInput(
        map['functions'],
        (value) =>
            pulumi.decodeObjectList(value, GradientaiAgentFunction.fromMap),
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
          GradientaiAgentKnowledgeBase.fromMap,
        ),
      ),
      maxTokens: pulumi.decodeOptionalInput(map['maxTokens'], pulumi.decodeInt),
      modelUuid: pulumi.decodeOptionalInput(
        map['modelUuid'],
        pulumi.decodeString,
      ),
      models: pulumi.decodeOptionalInput(
        map['models'],
        (value) => pulumi.decodeObjectList(value, GradientaiAgentModel.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      openAiApiKeys: pulumi.decodeOptionalInput(
        map['openAiApiKeys'],
        (value) =>
            pulumi.decodeObjectList(value, GradientaiAgentOpenAiApiKey.fromMap),
      ),
      openAiKeyUuid: pulumi.decodeOptionalInput(
        map['openAiKeyUuid'],
        pulumi.decodeString,
      ),
      parentAgents: pulumi.decodeOptionalInput(
        map['parentAgents'],
        (value) =>
            pulumi.decodeObjectList(value, GradientaiAgentParentAgent.fromMap),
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
            pulumi.decodeObjectList(value, GradientaiAgentTemplate.fromMap),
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
