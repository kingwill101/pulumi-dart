// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gradientai_agents_by_openai_api_key_agent_agent_guardrail.dart';
import 'get_gradientai_agents_by_openai_api_key_agent_anthropic_api_key.dart';
import 'get_gradientai_agents_by_openai_api_key_agent_api_key.dart';
import 'get_gradientai_agents_by_openai_api_key_agent_api_key_info.dart';
import 'get_gradientai_agents_by_openai_api_key_agent_chatbot.dart';
import 'get_gradientai_agents_by_openai_api_key_agent_chatbot_identifier.dart';
import 'get_gradientai_agents_by_openai_api_key_agent_child_agent.dart';
import 'get_gradientai_agents_by_openai_api_key_agent_deployment.dart';
import 'get_gradientai_agents_by_openai_api_key_agent_function.dart';
import 'get_gradientai_agents_by_openai_api_key_agent_knowledge_base.dart';
import 'get_gradientai_agents_by_openai_api_key_agent_model.dart';
import 'get_gradientai_agents_by_openai_api_key_agent_open_ai_api_key.dart';
import 'get_gradientai_agents_by_openai_api_key_agent_parent_agent.dart';
import 'get_gradientai_agents_by_openai_api_key_agent_template.dart';

class const GetGradientaiAgentsByOpenaiApiKeyAgent({
  /// AgentGuardrail represents a Guardrail attached to Gen AI Agent
  final pulumi.Input<
    List<GetGradientaiAgentsByOpenaiApiKeyAgentAgentGuardrail>?
  >?
  agentGuardrails,

  /// ID of the Agent to retrieve
  required final pulumi.Input<String> agentId,

  /// Anthropic API Key information
  final pulumi.Input<
    List<GetGradientaiAgentsByOpenaiApiKeyAgentAnthropicApiKey>?
  >?
  anthropicApiKeys,

  /// List of API Key Infos
  final pulumi.Input<List<GetGradientaiAgentsByOpenaiApiKeyAgentApiKeyInfo>?>?
  apiKeyInfos,

  /// List of API Keys
  final pulumi.Input<List<GetGradientaiAgentsByOpenaiApiKeyAgentApiKey>?>?
  apiKeys,

  /// List of Chatbot Identifiers
  final pulumi.Input<
    List<GetGradientaiAgentsByOpenaiApiKeyAgentChatbotIdentifier>?
  >?
  chatbotIdentifiers,

  /// ChatBot configuration
  final pulumi.Input<List<GetGradientaiAgentsByOpenaiApiKeyAgentChatbot>?>?
  chatbots,

  /// List of child agents
  required final pulumi.Input<
    List<GetGradientaiAgentsByOpenaiApiKeyAgentChildAgent>
  >
  childAgents,

  /// Timestamp when the Agent was created
  required final pulumi.Input<String> createdAt,

  /// List of API Key Infos
  final pulumi.Input<List<GetGradientaiAgentsByOpenaiApiKeyAgentDeployment>?>?
  deployments,

  /// Description for the Agent
  final pulumi.Input<String?>? description,

  /// List of API Key Infos
  final pulumi.Input<List<GetGradientaiAgentsByOpenaiApiKeyAgentFunction>?>?
  functions,

  /// If case condition
  final pulumi.Input<String?>? ifCase,

  /// Instruction for the Agent
  required final pulumi.Input<String> instruction,

  /// K value
  final pulumi.Input<int?>? k,

  /// List of Knowledge Bases
  final pulumi.Input<
    List<GetGradientaiAgentsByOpenaiApiKeyAgentKnowledgeBase>?
  >?
  knowledgeBases,

  /// Maximum tokens allowed
  final pulumi.Input<int?>? maxTokens,

  /// Model UUID of the Agent
  required final pulumi.Input<String> modelUuid,

  /// Model of the Agent
  required final pulumi.Input<List<GetGradientaiAgentsByOpenaiApiKeyAgentModel>>
  models,

  /// Name of the Agent
  required final pulumi.Input<String> name,

  /// OpenAI API Key information
  final pulumi.Input<List<GetGradientaiAgentsByOpenaiApiKeyAgentOpenAiApiKey>?>?
  openAiApiKeys,

  /// List of parent agents
  required final pulumi.Input<
    List<GetGradientaiAgentsByOpenaiApiKeyAgentParentAgent>
  >
  parentAgents,

  /// Project ID of the Agent
  required final pulumi.Input<String> projectId,

  /// Region where the Agent is deployed
  required final pulumi.Input<String> region,

  /// Retrieval method used
  final pulumi.Input<String?>? retrievalMethod,

  /// Timestamp when the route was created
  required final pulumi.Input<String> routeCreatedAt,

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
  final pulumi.Input<List<GetGradientaiAgentsByOpenaiApiKeyAgentTemplate>?>?
  templates,

  /// Top P sampling parameter
  final pulumi.Input<double?>? topP,

  /// Timestamp when the Agent was updated
  required final pulumi.Input<String> updatedAt,

  /// URL for the Agent
  final pulumi.Input<String?>? url,

  /// User ID linked with the Agent
  final pulumi.Input<String?>? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentGuardrails':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentsByOpenaiApiKeyAgentAgentGuardrail>,
            List<Map<String, dynamic>>
          >(
            agentGuardrails,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentsByOpenaiApiKeyAgentAgentGuardrail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'agentId': agentId,
      'anthropicApiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentsByOpenaiApiKeyAgentAnthropicApiKey>,
            List<Map<String, dynamic>>
          >(
            anthropicApiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentsByOpenaiApiKeyAgentAnthropicApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeyInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentsByOpenaiApiKeyAgentApiKeyInfo>,
            List<Map<String, dynamic>>
          >(
            apiKeyInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentsByOpenaiApiKeyAgentApiKeyInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentsByOpenaiApiKeyAgentApiKey>,
            List<Map<String, dynamic>>
          >(
            apiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentsByOpenaiApiKeyAgentApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbotIdentifiers':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentsByOpenaiApiKeyAgentChatbotIdentifier>,
            List<Map<String, dynamic>>
          >(
            chatbotIdentifiers,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentsByOpenaiApiKeyAgentChatbotIdentifier,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbots':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentsByOpenaiApiKeyAgentChatbot>,
            List<Map<String, dynamic>>
          >(
            chatbots,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentsByOpenaiApiKeyAgentChatbot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'childAgents':
          pulumi.Input.mapInputValue<
            List<GetGradientaiAgentsByOpenaiApiKeyAgentChildAgent>,
            List<Map<String, dynamic>>
          >(
            childAgents,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentsByOpenaiApiKeyAgentChildAgent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createdAt': createdAt,
      'deployments':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentsByOpenaiApiKeyAgentDeployment>,
            List<Map<String, dynamic>>
          >(
            deployments,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentsByOpenaiApiKeyAgentDeployment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'functions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentsByOpenaiApiKeyAgentFunction>,
            List<Map<String, dynamic>>
          >(
            functions,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentsByOpenaiApiKeyAgentFunction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ifCase': ?ifCase,
      'instruction': instruction,
      'k': ?k,
      'knowledgeBases':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentsByOpenaiApiKeyAgentKnowledgeBase>,
            List<Map<String, dynamic>>
          >(
            knowledgeBases,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentsByOpenaiApiKeyAgentKnowledgeBase,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxTokens': ?maxTokens,
      'modelUuid': modelUuid,
      'models':
          pulumi.Input.mapInputValue<
            List<GetGradientaiAgentsByOpenaiApiKeyAgentModel>,
            List<Map<String, dynamic>>
          >(
            models,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentsByOpenaiApiKeyAgentModel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'openAiApiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentsByOpenaiApiKeyAgentOpenAiApiKey>,
            List<Map<String, dynamic>>
          >(
            openAiApiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentsByOpenaiApiKeyAgentOpenAiApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parentAgents':
          pulumi.Input.mapInputValue<
            List<GetGradientaiAgentsByOpenaiApiKeyAgentParentAgent>,
            List<Map<String, dynamic>>
          >(
            parentAgents,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentsByOpenaiApiKeyAgentParentAgent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'projectId': projectId,
      'region': region,
      'retrievalMethod': ?retrievalMethod,
      'routeCreatedAt': routeCreatedAt,
      'routeCreatedBy': ?routeCreatedBy,
      'routeName': ?routeName,
      'routeUuid': ?routeUuid,
      'tags': ?tags,
      'temperature': ?temperature,
      'templates':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentsByOpenaiApiKeyAgentTemplate>,
            List<Map<String, dynamic>>
          >(
            templates,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentsByOpenaiApiKeyAgentTemplate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'topP': ?topP,
      'updatedAt': updatedAt,
      'url': ?url,
      'userId': ?userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentGuardrails: pulumi.decodeOptionalInput(
        map['agentGuardrails'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentsByOpenaiApiKeyAgentAgentGuardrail.fromMap,
        ),
      ),
      agentId: pulumi.decodeInput(map['agentId'], pulumi.decodeString),
      anthropicApiKeys: pulumi.decodeOptionalInput(
        map['anthropicApiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentsByOpenaiApiKeyAgentAnthropicApiKey.fromMap,
        ),
      ),
      apiKeyInfos: pulumi.decodeOptionalInput(
        map['apiKeyInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentsByOpenaiApiKeyAgentApiKeyInfo.fromMap,
        ),
      ),
      apiKeys: pulumi.decodeOptionalInput(
        map['apiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentsByOpenaiApiKeyAgentApiKey.fromMap,
        ),
      ),
      chatbotIdentifiers: pulumi.decodeOptionalInput(
        map['chatbotIdentifiers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentsByOpenaiApiKeyAgentChatbotIdentifier.fromMap,
        ),
      ),
      chatbots: pulumi.decodeOptionalInput(
        map['chatbots'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentsByOpenaiApiKeyAgentChatbot.fromMap,
        ),
      ),
      childAgents: pulumi.decodeInput(
        map['childAgents'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentsByOpenaiApiKeyAgentChildAgent.fromMap,
        ),
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      deployments: pulumi.decodeOptionalInput(
        map['deployments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentsByOpenaiApiKeyAgentDeployment.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      functions: pulumi.decodeOptionalInput(
        map['functions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentsByOpenaiApiKeyAgentFunction.fromMap,
        ),
      ),
      ifCase: pulumi.decodeOptionalInput(map['ifCase'], pulumi.decodeString),
      instruction: pulumi.decodeInput(map['instruction'], pulumi.decodeString),
      k: pulumi.decodeOptionalInput(map['k'], pulumi.decodeInt),
      knowledgeBases: pulumi.decodeOptionalInput(
        map['knowledgeBases'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentsByOpenaiApiKeyAgentKnowledgeBase.fromMap,
        ),
      ),
      maxTokens: pulumi.decodeOptionalInput(map['maxTokens'], pulumi.decodeInt),
      modelUuid: pulumi.decodeInput(map['modelUuid'], pulumi.decodeString),
      models: pulumi.decodeInput(
        map['models'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentsByOpenaiApiKeyAgentModel.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      openAiApiKeys: pulumi.decodeOptionalInput(
        map['openAiApiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentsByOpenaiApiKeyAgentOpenAiApiKey.fromMap,
        ),
      ),
      parentAgents: pulumi.decodeInput(
        map['parentAgents'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentsByOpenaiApiKeyAgentParentAgent.fromMap,
        ),
      ),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      retrievalMethod: pulumi.decodeOptionalInput(
        map['retrievalMethod'],
        pulumi.decodeString,
      ),
      routeCreatedAt: pulumi.decodeInput(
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
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentsByOpenaiApiKeyAgentTemplate.fromMap,
        ),
      ),
      topP: pulumi.decodeOptionalInput(map['topP'], pulumi.decodeNumber),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
    );
  }
}
