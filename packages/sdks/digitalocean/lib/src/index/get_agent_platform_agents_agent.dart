// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_agents_agent_agent_guardrail.dart';
import 'get_agent_platform_agents_agent_anthropic_api_key.dart';
import 'get_agent_platform_agents_agent_api_key.dart';
import 'get_agent_platform_agents_agent_api_key_info.dart';
import 'get_agent_platform_agents_agent_chatbot.dart';
import 'get_agent_platform_agents_agent_chatbot_identifier.dart';
import 'get_agent_platform_agents_agent_child_agent.dart';
import 'get_agent_platform_agents_agent_deployment.dart';
import 'get_agent_platform_agents_agent_function.dart';
import 'get_agent_platform_agents_agent_knowledge_base.dart';
import 'get_agent_platform_agents_agent_model.dart';
import 'get_agent_platform_agents_agent_open_ai_api_key.dart';
import 'get_agent_platform_agents_agent_parent_agent.dart';
import 'get_agent_platform_agents_agent_template.dart';

class const GetAgentPlatformAgentsAgent({
  /// AgentGuardrail represents a Guardrail attached to Gen AI Agent
  required final pulumi.Input<List<GetAgentPlatformAgentsAgentAgentGuardrail>>
  agentGuardrails,

  /// ID of the Agent to retrieve
  required final pulumi.Input<String> agentId,

  /// Anthropic API Key information
  required final pulumi.Input<List<GetAgentPlatformAgentsAgentAnthropicApiKey>>
  anthropicApiKeys,

  /// List of API Key Infos
  required final pulumi.Input<List<GetAgentPlatformAgentsAgentApiKeyInfo>>
  apiKeyInfos,

  /// List of API Keys
  required final pulumi.Input<List<GetAgentPlatformAgentsAgentApiKey>> apiKeys,

  /// List of Chatbot Identifiers
  required final pulumi.Input<
    List<GetAgentPlatformAgentsAgentChatbotIdentifier>
  >
  chatbotIdentifiers,

  /// ChatBot configuration
  required final pulumi.Input<List<GetAgentPlatformAgentsAgentChatbot>>
  chatbots,

  /// List of child agents
  required final pulumi.Input<List<GetAgentPlatformAgentsAgentChildAgent>>
  childAgents,

  /// Timestamp when the Agent was created
  required final pulumi.Input<String> createdAt,

  /// List of API Key Infos
  required final pulumi.Input<List<GetAgentPlatformAgentsAgentDeployment>>
  deployments,

  /// Description for the Agent
  required final pulumi.Input<String> description,

  /// List of API Key Infos
  required final pulumi.Input<List<GetAgentPlatformAgentsAgentFunction>>
  functions,

  /// If case condition
  required final pulumi.Input<String> ifCase,

  /// Instruction for the Agent
  required final pulumi.Input<String> instruction,

  /// K value
  required final pulumi.Input<int> k,

  /// List of Knowledge Bases
  required final pulumi.Input<List<GetAgentPlatformAgentsAgentKnowledgeBase>>
  knowledgeBases,

  /// Maximum tokens allowed
  required final pulumi.Input<int> maxTokens,

  /// Model UUID of the Agent
  required final pulumi.Input<String> modelUuid,

  /// Model of the Agent
  required final pulumi.Input<List<GetAgentPlatformAgentsAgentModel>> models,

  /// Name of the Agent
  required final pulumi.Input<String> name,

  /// OpenAI API Key information
  required final pulumi.Input<List<GetAgentPlatformAgentsAgentOpenAiApiKey>>
  openAiApiKeys,

  /// List of parent agents
  required final pulumi.Input<List<GetAgentPlatformAgentsAgentParentAgent>>
  parentAgents,

  /// Project ID of the Agent
  required final pulumi.Input<String> projectId,

  /// Region where the Agent is deployed
  required final pulumi.Input<String> region,

  /// Retrieval method used
  required final pulumi.Input<String> retrievalMethod,

  /// Timestamp when the route was created
  required final pulumi.Input<String> routeCreatedAt,

  /// User who created the route
  required final pulumi.Input<String> routeCreatedBy,

  /// Route name
  required final pulumi.Input<String> routeName,

  /// Route UUID
  required final pulumi.Input<String> routeUuid,

  /// List of Tags
  required final pulumi.Input<List<String>> tags,

  /// Agent temperature setting
  required final pulumi.Input<double> temperature,

  /// Agent Template
  required final pulumi.Input<List<GetAgentPlatformAgentsAgentTemplate>>
  templates,

  /// Top P sampling parameter
  required final pulumi.Input<double> topP,

  /// Timestamp when the Agent was updated
  required final pulumi.Input<String> updatedAt,

  /// URL for the Agent
  required final pulumi.Input<String> url,

  /// User ID linked with the Agent
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentGuardrails':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformAgentsAgentAgentGuardrail>,
            List<Map<String, dynamic>>
          >(
            agentGuardrails,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsAgentAgentGuardrail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'agentId': agentId,
      'anthropicApiKeys':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformAgentsAgentAnthropicApiKey>,
            List<Map<String, dynamic>>
          >(
            anthropicApiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsAgentAnthropicApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeyInfos':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformAgentsAgentApiKeyInfo>,
            List<Map<String, dynamic>>
          >(
            apiKeyInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsAgentApiKeyInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeys':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformAgentsAgentApiKey>,
            List<Map<String, dynamic>>
          >(
            apiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsAgentApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbotIdentifiers':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformAgentsAgentChatbotIdentifier>,
            List<Map<String, dynamic>>
          >(
            chatbotIdentifiers,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsAgentChatbotIdentifier,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbots':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformAgentsAgentChatbot>,
            List<Map<String, dynamic>>
          >(
            chatbots,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsAgentChatbot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'childAgents':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformAgentsAgentChildAgent>,
            List<Map<String, dynamic>>
          >(
            childAgents,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsAgentChildAgent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createdAt': createdAt,
      'deployments':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformAgentsAgentDeployment>,
            List<Map<String, dynamic>>
          >(
            deployments,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsAgentDeployment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': description,
      'functions':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformAgentsAgentFunction>,
            List<Map<String, dynamic>>
          >(
            functions,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsAgentFunction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ifCase': ifCase,
      'instruction': instruction,
      'k': k,
      'knowledgeBases':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformAgentsAgentKnowledgeBase>,
            List<Map<String, dynamic>>
          >(
            knowledgeBases,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsAgentKnowledgeBase,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxTokens': maxTokens,
      'modelUuid': modelUuid,
      'models':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformAgentsAgentModel>,
            List<Map<String, dynamic>>
          >(
            models,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsAgentModel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'openAiApiKeys':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformAgentsAgentOpenAiApiKey>,
            List<Map<String, dynamic>>
          >(
            openAiApiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsAgentOpenAiApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parentAgents':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformAgentsAgentParentAgent>,
            List<Map<String, dynamic>>
          >(
            parentAgents,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsAgentParentAgent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'projectId': projectId,
      'region': region,
      'retrievalMethod': retrievalMethod,
      'routeCreatedAt': routeCreatedAt,
      'routeCreatedBy': routeCreatedBy,
      'routeName': routeName,
      'routeUuid': routeUuid,
      'tags': tags,
      'temperature': temperature,
      'templates':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformAgentsAgentTemplate>,
            List<Map<String, dynamic>>
          >(
            templates,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsAgentTemplate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'topP': topP,
      'updatedAt': updatedAt,
      'url': url,
      'userId': userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentGuardrails: pulumi.decodeInput(
        map['agentGuardrails'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsAgentAgentGuardrail.fromMap,
        ),
      ),
      agentId: pulumi.decodeInput(map['agentId'], pulumi.decodeString),
      anthropicApiKeys: pulumi.decodeInput(
        map['anthropicApiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsAgentAnthropicApiKey.fromMap,
        ),
      ),
      apiKeyInfos: pulumi.decodeInput(
        map['apiKeyInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsAgentApiKeyInfo.fromMap,
        ),
      ),
      apiKeys: pulumi.decodeInput(
        map['apiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsAgentApiKey.fromMap,
        ),
      ),
      chatbotIdentifiers: pulumi.decodeInput(
        map['chatbotIdentifiers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsAgentChatbotIdentifier.fromMap,
        ),
      ),
      chatbots: pulumi.decodeInput(
        map['chatbots'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsAgentChatbot.fromMap,
        ),
      ),
      childAgents: pulumi.decodeInput(
        map['childAgents'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsAgentChildAgent.fromMap,
        ),
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      deployments: pulumi.decodeInput(
        map['deployments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsAgentDeployment.fromMap,
        ),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      functions: pulumi.decodeInput(
        map['functions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsAgentFunction.fromMap,
        ),
      ),
      ifCase: pulumi.decodeInput(map['ifCase'], pulumi.decodeString),
      instruction: pulumi.decodeInput(map['instruction'], pulumi.decodeString),
      k: pulumi.decodeInput(map['k'], pulumi.decodeInt),
      knowledgeBases: pulumi.decodeInput(
        map['knowledgeBases'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsAgentKnowledgeBase.fromMap,
        ),
      ),
      maxTokens: pulumi.decodeInput(map['maxTokens'], pulumi.decodeInt),
      modelUuid: pulumi.decodeInput(map['modelUuid'], pulumi.decodeString),
      models: pulumi.decodeInput(
        map['models'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsAgentModel.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      openAiApiKeys: pulumi.decodeInput(
        map['openAiApiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsAgentOpenAiApiKey.fromMap,
        ),
      ),
      parentAgents: pulumi.decodeInput(
        map['parentAgents'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsAgentParentAgent.fromMap,
        ),
      ),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      retrievalMethod: pulumi.decodeInput(
        map['retrievalMethod'],
        pulumi.decodeString,
      ),
      routeCreatedAt: pulumi.decodeInput(
        map['routeCreatedAt'],
        pulumi.decodeString,
      ),
      routeCreatedBy: pulumi.decodeInput(
        map['routeCreatedBy'],
        pulumi.decodeString,
      ),
      routeName: pulumi.decodeInput(map['routeName'], pulumi.decodeString),
      routeUuid: pulumi.decodeInput(map['routeUuid'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      temperature: pulumi.decodeInput(map['temperature'], pulumi.decodeNumber),
      templates: pulumi.decodeInput(
        map['templates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsAgentTemplate.fromMap,
        ),
      ),
      topP: pulumi.decodeInput(map['topP'], pulumi.decodeNumber),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}
