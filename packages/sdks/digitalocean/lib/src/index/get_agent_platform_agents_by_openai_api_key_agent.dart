// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_agents_by_openai_api_key_agent_agent_guardrail.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_anthropic_api_key.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_api_key.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_api_key_info.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_chatbot.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_chatbot_identifier.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_child_agent.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_deployment.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_function.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_knowledge_base.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_model.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_open_ai_api_key.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_parent_agent.dart';
import 'get_agent_platform_agents_by_openai_api_key_agent_template.dart';

class const GetAgentPlatformAgentsByOpenaiApiKeyAgent({
  /// AgentGuardrail represents a Guardrail attached to Gen AI Agent
  final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentAgentGuardrail>?
  >?
  agentGuardrails,

  /// ID of the Agent to retrieve
  required final pulumi.Input<String> agentId,

  /// Anthropic API Key information
  final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentAnthropicApiKey>?
  >?
  anthropicApiKeys,

  /// List of API Key Infos
  final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentApiKeyInfo>?
  >?
  apiKeyInfos,

  /// List of API Keys
  final pulumi.Input<List<GetAgentPlatformAgentsByOpenaiApiKeyAgentApiKey>?>?
  apiKeys,

  /// List of Chatbot Identifiers
  final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentChatbotIdentifier>?
  >?
  chatbotIdentifiers,

  /// ChatBot configuration
  final pulumi.Input<List<GetAgentPlatformAgentsByOpenaiApiKeyAgentChatbot>?>?
  chatbots,

  /// List of child agents
  required final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgent>
  >
  childAgents,

  /// Timestamp when the Agent was created
  required final pulumi.Input<String> createdAt,

  /// List of API Key Infos
  final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentDeployment>?
  >?
  deployments,

  /// Description for the Agent
  final pulumi.Input<String?>? description,

  /// List of API Key Infos
  final pulumi.Input<List<GetAgentPlatformAgentsByOpenaiApiKeyAgentFunction>?>?
  functions,

  /// If case condition
  final pulumi.Input<String?>? ifCase,

  /// Instruction for the Agent
  required final pulumi.Input<String> instruction,

  /// K value
  final pulumi.Input<int?>? k,

  /// List of Knowledge Bases
  final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentKnowledgeBase>?
  >?
  knowledgeBases,

  /// Maximum tokens allowed
  final pulumi.Input<int?>? maxTokens,

  /// Model UUID of the Agent
  required final pulumi.Input<String> modelUuid,

  /// Model of the Agent
  required final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentModel>
  >
  models,

  /// Name of the Agent
  required final pulumi.Input<String> name,

  /// OpenAI API Key information
  final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentOpenAiApiKey>?
  >?
  openAiApiKeys,

  /// List of parent agents
  required final pulumi.Input<
    List<GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgent>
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
  final pulumi.Input<List<GetAgentPlatformAgentsByOpenaiApiKeyAgentTemplate>?>?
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
            List<GetAgentPlatformAgentsByOpenaiApiKeyAgentAgentGuardrail>,
            List<Map<String, dynamic>>
          >(
            agentGuardrails,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentAgentGuardrail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'agentId': agentId,
      'anthropicApiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentsByOpenaiApiKeyAgentAnthropicApiKey>,
            List<Map<String, dynamic>>
          >(
            anthropicApiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentAnthropicApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeyInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentsByOpenaiApiKeyAgentApiKeyInfo>,
            List<Map<String, dynamic>>
          >(
            apiKeyInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentApiKeyInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentsByOpenaiApiKeyAgentApiKey>,
            List<Map<String, dynamic>>
          >(
            apiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbotIdentifiers':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentsByOpenaiApiKeyAgentChatbotIdentifier>,
            List<Map<String, dynamic>>
          >(
            chatbotIdentifiers,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentChatbotIdentifier,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbots':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentsByOpenaiApiKeyAgentChatbot>,
            List<Map<String, dynamic>>
          >(
            chatbots,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentChatbot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'childAgents':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgent>,
            List<Map<String, dynamic>>
          >(
            childAgents,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createdAt': createdAt,
      'deployments':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentsByOpenaiApiKeyAgentDeployment>,
            List<Map<String, dynamic>>
          >(
            deployments,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentDeployment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'functions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentsByOpenaiApiKeyAgentFunction>,
            List<Map<String, dynamic>>
          >(
            functions,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentFunction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ifCase': ?ifCase,
      'instruction': instruction,
      'k': ?k,
      'knowledgeBases':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentsByOpenaiApiKeyAgentKnowledgeBase>,
            List<Map<String, dynamic>>
          >(
            knowledgeBases,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentKnowledgeBase,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxTokens': ?maxTokens,
      'modelUuid': modelUuid,
      'models':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformAgentsByOpenaiApiKeyAgentModel>,
            List<Map<String, dynamic>>
          >(
            models,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentModel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'openAiApiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentsByOpenaiApiKeyAgentOpenAiApiKey>,
            List<Map<String, dynamic>>
          >(
            openAiApiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentOpenAiApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parentAgents':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgent>,
            List<Map<String, dynamic>>
          >(
            parentAgents,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgent,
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
            List<GetAgentPlatformAgentsByOpenaiApiKeyAgentTemplate>,
            List<Map<String, dynamic>>
          >(
            templates,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsByOpenaiApiKeyAgentTemplate,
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
          GetAgentPlatformAgentsByOpenaiApiKeyAgentAgentGuardrail.fromMap,
        ),
      ),
      agentId: pulumi.decodeInput(map['agentId'], pulumi.decodeString),
      anthropicApiKeys: pulumi.decodeOptionalInput(
        map['anthropicApiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentAnthropicApiKey.fromMap,
        ),
      ),
      apiKeyInfos: pulumi.decodeOptionalInput(
        map['apiKeyInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentApiKeyInfo.fromMap,
        ),
      ),
      apiKeys: pulumi.decodeOptionalInput(
        map['apiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentApiKey.fromMap,
        ),
      ),
      chatbotIdentifiers: pulumi.decodeOptionalInput(
        map['chatbotIdentifiers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentChatbotIdentifier.fromMap,
        ),
      ),
      chatbots: pulumi.decodeOptionalInput(
        map['chatbots'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentChatbot.fromMap,
        ),
      ),
      childAgents: pulumi.decodeInput(
        map['childAgents'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentChildAgent.fromMap,
        ),
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      deployments: pulumi.decodeOptionalInput(
        map['deployments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentDeployment.fromMap,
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
          GetAgentPlatformAgentsByOpenaiApiKeyAgentFunction.fromMap,
        ),
      ),
      ifCase: pulumi.decodeOptionalInput(map['ifCase'], pulumi.decodeString),
      instruction: pulumi.decodeInput(map['instruction'], pulumi.decodeString),
      k: pulumi.decodeOptionalInput(map['k'], pulumi.decodeInt),
      knowledgeBases: pulumi.decodeOptionalInput(
        map['knowledgeBases'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentKnowledgeBase.fromMap,
        ),
      ),
      maxTokens: pulumi.decodeOptionalInput(map['maxTokens'], pulumi.decodeInt),
      modelUuid: pulumi.decodeInput(map['modelUuid'], pulumi.decodeString),
      models: pulumi.decodeInput(
        map['models'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentModel.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      openAiApiKeys: pulumi.decodeOptionalInput(
        map['openAiApiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentOpenAiApiKey.fromMap,
        ),
      ),
      parentAgents: pulumi.decodeInput(
        map['parentAgents'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgent.fromMap,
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
          GetAgentPlatformAgentsByOpenaiApiKeyAgentTemplate.fromMap,
        ),
      ),
      topP: pulumi.decodeOptionalInput(map['topP'], pulumi.decodeNumber),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
    );
  }
}
