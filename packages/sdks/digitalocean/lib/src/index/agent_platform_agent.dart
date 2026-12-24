import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_platform_agent_agent_guardrail.dart';
import 'agent_platform_agent_anthropic_api_key.dart';
import 'agent_platform_agent_api_key.dart';
import 'agent_platform_agent_api_key_info.dart';
import 'agent_platform_agent_args.dart';
import 'agent_platform_agent_chatbot.dart';
import 'agent_platform_agent_chatbot_identifier.dart';
import 'agent_platform_agent_child_agent.dart';
import 'agent_platform_agent_deployment.dart';
import 'agent_platform_agent_function.dart';
import 'agent_platform_agent_knowledge_base.dart';
import 'agent_platform_agent_model.dart';
import 'agent_platform_agent_open_ai_api_key.dart';
import 'agent_platform_agent_parent_agent.dart';
import 'agent_platform_agent_state.dart';
import 'agent_platform_agent_template.dart';

class AgentPlatformAgent extends pulumi.CustomResource {
  /// AgentGuardrail represents a Guardrail attached to Gen AI Agent
  late final pulumi.Output<List<AgentPlatformAgentAgentGuardrail>?>
  agentGuardrails;

  /// Anthropic API Key information
  late final pulumi.Output<List<AgentPlatformAgentAnthropicApiKey>?>
  anthropicApiKeys;

  /// Optional Anthropic API key ID to use with Anthropic models
  late final pulumi.Output<String?> anthropicKeyUuid;

  /// List of API Key Infos
  late final pulumi.Output<List<AgentPlatformAgentApiKeyInfo>?> apiKeyInfos;

  /// List of API Keys
  late final pulumi.Output<List<AgentPlatformAgentApiKey>?> apiKeys;

  /// List of Chatbot Identifiers
  late final pulumi.Output<List<AgentPlatformAgentChatbotIdentifier>?>
  chatbotIdentifiers;

  /// ChatBot configuration
  late final pulumi.Output<List<AgentPlatformAgentChatbot>?> chatbots;

  /// List of child agents
  late final pulumi.Output<List<AgentPlatformAgentChildAgent>> childAgents;

  /// Timestamp when the Agent was created
  late final pulumi.Output<String?> createdAt;

  /// List of API Key Infos
  late final pulumi.Output<List<AgentPlatformAgentDeployment>?> deployments;

  /// Description for the Agent
  late final pulumi.Output<String?> description;

  /// List of Functions
  late final pulumi.Output<List<AgentPlatformAgentFunction>?> functions;

  /// If case condition
  late final pulumi.Output<String?> ifCase;

  /// Instruction for the Agent
  late final pulumi.Output<String> instruction;

  /// K value
  late final pulumi.Output<int?> k;

  /// Ids of the knowledge base(s) to attach to the agent
  late final pulumi.Output<List<String>?> knowledgeBaseUuids;

  /// List of Knowledge Bases
  late final pulumi.Output<List<AgentPlatformAgentKnowledgeBase>>
  knowledgeBases;

  /// Maximum tokens allowed
  late final pulumi.Output<int?> maxTokens;

  /// Model UUID of the Agent
  late final pulumi.Output<String> modelUuid;

  /// Model of the Agent
  late final pulumi.Output<List<AgentPlatformAgentModel>> models;

  /// Name of the Agent
  late final pulumi.Output<String> name;

  /// OpenAI API Key information
  late final pulumi.Output<List<AgentPlatformAgentOpenAiApiKey>?> openAiApiKeys;

  /// Optional OpenAI API key ID to use with OpenAI models
  late final pulumi.Output<String?> openAiKeyUuid;

  /// List of child agents
  late final pulumi.Output<List<AgentPlatformAgentParentAgent>> parentAgents;

  /// Project ID of the Agent
  late final pulumi.Output<String> projectId;

  /// Indicates if the agent should provide citations in responses
  late final pulumi.Output<bool?> provideCitations;

  /// Region where the Agent is deployed
  late final pulumi.Output<String> region;

  /// Retrieval method used
  late final pulumi.Output<String?> retrievalMethod;

  /// Timestamp when the route was created
  late final pulumi.Output<String> routeCreatedAt;

  /// User who created the route
  late final pulumi.Output<String?> routeCreatedBy;

  /// Route name
  late final pulumi.Output<String?> routeName;

  /// Route UUID
  late final pulumi.Output<String?> routeUuid;

  /// List of Tags
  late final pulumi.Output<List<String>?> tags;

  /// Agent temperature setting
  late final pulumi.Output<double?> temperature;

  /// Agent Template
  late final pulumi.Output<List<AgentPlatformAgentTemplate>?> templates;

  /// Top P sampling parameter
  late final pulumi.Output<double?> topP;

  /// Timestamp when the Agent was updated
  late final pulumi.Output<String> updatedAt;

  /// URL for the Agent
  late final pulumi.Output<String?> url;

  /// User ID linked with the Agent
  late final pulumi.Output<String?> userId;

  /// Identifier for the workspace
  late final pulumi.Output<String?> workspaceUuid;

  /// Creates a new [AgentPlatformAgent].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [AgentPlatformAgent]. {@macro pulumi_index_agent_platform_agent_agent_platform_agent_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  AgentPlatformAgent(
    String name, {
    AgentPlatformAgentArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'digitalocean:index/agentPlatformAgent:AgentPlatformAgent',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '4.89.0').merge(options),
       ) {
    agentGuardrails = registerOutput<List<AgentPlatformAgentAgentGuardrail>?>(
      'agentGuardrails',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentAgentGuardrail.fromMap,
        ),
      ),
    );
    anthropicApiKeys = registerOutput<List<AgentPlatformAgentAnthropicApiKey>?>(
      'anthropicApiKeys',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentAnthropicApiKey.fromMap,
        ),
      ),
    );
    anthropicKeyUuid = registerOutput<String?>('anthropicKeyUuid');
    apiKeyInfos = registerOutput<List<AgentPlatformAgentApiKeyInfo>?>(
      'apiKeyInfos',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentApiKeyInfo.fromMap,
        ),
      ),
    );
    apiKeys = registerOutput<List<AgentPlatformAgentApiKey>?>(
      'apiKeys',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) =>
            pulumi.decodeObjectList(value, AgentPlatformAgentApiKey.fromMap),
      ),
    );
    chatbotIdentifiers =
        registerOutput<List<AgentPlatformAgentChatbotIdentifier>?>(
          'chatbotIdentifiers',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              AgentPlatformAgentChatbotIdentifier.fromMap,
            ),
          ),
        );
    chatbots = registerOutput<List<AgentPlatformAgentChatbot>?>(
      'chatbots',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) =>
            pulumi.decodeObjectList(value, AgentPlatformAgentChatbot.fromMap),
      ),
    );
    childAgents = registerOutput<List<AgentPlatformAgentChildAgent>>(
      'childAgents',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentChildAgent.fromMap,
        ),
      ),
    );
    createdAt = registerOutput<String?>('createdAt');
    deployments = registerOutput<List<AgentPlatformAgentDeployment>?>(
      'deployments',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentDeployment.fromMap,
        ),
      ),
    );
    description = registerOutput<String?>('description');
    functions = registerOutput<List<AgentPlatformAgentFunction>?>(
      'functions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) =>
            pulumi.decodeObjectList(value, AgentPlatformAgentFunction.fromMap),
      ),
    );
    ifCase = registerOutput<String?>('ifCase');
    instruction = registerOutput<String>('instruction');
    k = registerOutput<int?>('k');
    knowledgeBaseUuids = registerOutput<List<String>?>(
      'knowledgeBaseUuids',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    knowledgeBases = registerOutput<List<AgentPlatformAgentKnowledgeBase>>(
      'knowledgeBases',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentKnowledgeBase.fromMap,
        ),
      ),
    );
    maxTokens = registerOutput<int?>('maxTokens');
    modelUuid = registerOutput<String>('modelUuid');
    models = registerOutput<List<AgentPlatformAgentModel>>(
      'models',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) =>
            pulumi.decodeObjectList(value, AgentPlatformAgentModel.fromMap),
      ),
    );
    this.name = registerOutput<String>('name');
    openAiApiKeys = registerOutput<List<AgentPlatformAgentOpenAiApiKey>?>(
      'openAiApiKeys',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentOpenAiApiKey.fromMap,
        ),
      ),
    );
    openAiKeyUuid = registerOutput<String?>('openAiKeyUuid');
    parentAgents = registerOutput<List<AgentPlatformAgentParentAgent>>(
      'parentAgents',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentParentAgent.fromMap,
        ),
      ),
    );
    projectId = registerOutput<String>('projectId');
    provideCitations = registerOutput<bool?>('provideCitations');
    region = registerOutput<String>('region');
    retrievalMethod = registerOutput<String?>('retrievalMethod');
    routeCreatedAt = registerOutput<String>('routeCreatedAt');
    routeCreatedBy = registerOutput<String?>('routeCreatedBy');
    routeName = registerOutput<String?>('routeName');
    routeUuid = registerOutput<String?>('routeUuid');
    tags = registerOutput<List<String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    temperature = registerOutput<double?>('temperature');
    templates = registerOutput<List<AgentPlatformAgentTemplate>?>(
      'templates',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) =>
            pulumi.decodeObjectList(value, AgentPlatformAgentTemplate.fromMap),
      ),
    );
    topP = registerOutput<double?>('topP');
    updatedAt = registerOutput<String>('updatedAt');
    url = registerOutput<String?>('url');
    userId = registerOutput<String?>('userId');
    workspaceUuid = registerOutput<String?>('workspaceUuid');
  }

  /// Gets an existing [AgentPlatformAgent] resource's state with the given [name] and [id].
  static AgentPlatformAgent get(
    String name,
    pulumi.Input<String> id, {
    AgentPlatformAgentState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return AgentPlatformAgent._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  AgentPlatformAgent._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'digitalocean:index/agentPlatformAgent:AgentPlatformAgent',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    agentGuardrails = registerOutput<List<AgentPlatformAgentAgentGuardrail>?>(
      'agentGuardrails',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentAgentGuardrail.fromMap,
        ),
      ),
    );
    anthropicApiKeys = registerOutput<List<AgentPlatformAgentAnthropicApiKey>?>(
      'anthropicApiKeys',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentAnthropicApiKey.fromMap,
        ),
      ),
    );
    anthropicKeyUuid = registerOutput<String?>('anthropicKeyUuid');
    apiKeyInfos = registerOutput<List<AgentPlatformAgentApiKeyInfo>?>(
      'apiKeyInfos',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentApiKeyInfo.fromMap,
        ),
      ),
    );
    apiKeys = registerOutput<List<AgentPlatformAgentApiKey>?>(
      'apiKeys',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) =>
            pulumi.decodeObjectList(value, AgentPlatformAgentApiKey.fromMap),
      ),
    );
    chatbotIdentifiers =
        registerOutput<List<AgentPlatformAgentChatbotIdentifier>?>(
          'chatbotIdentifiers',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              AgentPlatformAgentChatbotIdentifier.fromMap,
            ),
          ),
        );
    chatbots = registerOutput<List<AgentPlatformAgentChatbot>?>(
      'chatbots',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) =>
            pulumi.decodeObjectList(value, AgentPlatformAgentChatbot.fromMap),
      ),
    );
    childAgents = registerOutput<List<AgentPlatformAgentChildAgent>>(
      'childAgents',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentChildAgent.fromMap,
        ),
      ),
    );
    createdAt = registerOutput<String?>('createdAt');
    deployments = registerOutput<List<AgentPlatformAgentDeployment>?>(
      'deployments',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentDeployment.fromMap,
        ),
      ),
    );
    description = registerOutput<String?>('description');
    functions = registerOutput<List<AgentPlatformAgentFunction>?>(
      'functions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) =>
            pulumi.decodeObjectList(value, AgentPlatformAgentFunction.fromMap),
      ),
    );
    ifCase = registerOutput<String?>('ifCase');
    instruction = registerOutput<String>('instruction');
    k = registerOutput<int?>('k');
    knowledgeBaseUuids = registerOutput<List<String>?>(
      'knowledgeBaseUuids',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    knowledgeBases = registerOutput<List<AgentPlatformAgentKnowledgeBase>>(
      'knowledgeBases',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentKnowledgeBase.fromMap,
        ),
      ),
    );
    maxTokens = registerOutput<int?>('maxTokens');
    modelUuid = registerOutput<String>('modelUuid');
    models = registerOutput<List<AgentPlatformAgentModel>>(
      'models',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) =>
            pulumi.decodeObjectList(value, AgentPlatformAgentModel.fromMap),
      ),
    );
    this.name = registerOutput<String>('name');
    openAiApiKeys = registerOutput<List<AgentPlatformAgentOpenAiApiKey>?>(
      'openAiApiKeys',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentOpenAiApiKey.fromMap,
        ),
      ),
    );
    openAiKeyUuid = registerOutput<String?>('openAiKeyUuid');
    parentAgents = registerOutput<List<AgentPlatformAgentParentAgent>>(
      'parentAgents',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentParentAgent.fromMap,
        ),
      ),
    );
    projectId = registerOutput<String>('projectId');
    provideCitations = registerOutput<bool?>('provideCitations');
    region = registerOutput<String>('region');
    retrievalMethod = registerOutput<String?>('retrievalMethod');
    routeCreatedAt = registerOutput<String>('routeCreatedAt');
    routeCreatedBy = registerOutput<String?>('routeCreatedBy');
    routeName = registerOutput<String?>('routeName');
    routeUuid = registerOutput<String?>('routeUuid');
    tags = registerOutput<List<String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    temperature = registerOutput<double?>('temperature');
    templates = registerOutput<List<AgentPlatformAgentTemplate>?>(
      'templates',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) =>
            pulumi.decodeObjectList(value, AgentPlatformAgentTemplate.fromMap),
      ),
    );
    topP = registerOutput<double?>('topP');
    updatedAt = registerOutput<String>('updatedAt');
    url = registerOutput<String?>('url');
    userId = registerOutput<String?>('userId');
    workspaceUuid = registerOutput<String?>('workspaceUuid');
  }

  /// Creates a typed reference to an existing [AgentPlatformAgent] resource.
  AgentPlatformAgent.reference(String urn)
    : super(
        'digitalocean:index/agentPlatformAgent:AgentPlatformAgent',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    agentGuardrails = registerOutput<List<AgentPlatformAgentAgentGuardrail>?>(
      'agentGuardrails',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentAgentGuardrail.fromMap,
        ),
      ),
    );
    anthropicApiKeys = registerOutput<List<AgentPlatformAgentAnthropicApiKey>?>(
      'anthropicApiKeys',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentAnthropicApiKey.fromMap,
        ),
      ),
    );
    anthropicKeyUuid = registerOutput<String?>('anthropicKeyUuid');
    apiKeyInfos = registerOutput<List<AgentPlatformAgentApiKeyInfo>?>(
      'apiKeyInfos',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentApiKeyInfo.fromMap,
        ),
      ),
    );
    apiKeys = registerOutput<List<AgentPlatformAgentApiKey>?>(
      'apiKeys',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) =>
            pulumi.decodeObjectList(value, AgentPlatformAgentApiKey.fromMap),
      ),
    );
    chatbotIdentifiers =
        registerOutput<List<AgentPlatformAgentChatbotIdentifier>?>(
          'chatbotIdentifiers',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              AgentPlatformAgentChatbotIdentifier.fromMap,
            ),
          ),
        );
    chatbots = registerOutput<List<AgentPlatformAgentChatbot>?>(
      'chatbots',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) =>
            pulumi.decodeObjectList(value, AgentPlatformAgentChatbot.fromMap),
      ),
    );
    childAgents = registerOutput<List<AgentPlatformAgentChildAgent>>(
      'childAgents',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentChildAgent.fromMap,
        ),
      ),
    );
    createdAt = registerOutput<String?>('createdAt');
    deployments = registerOutput<List<AgentPlatformAgentDeployment>?>(
      'deployments',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentDeployment.fromMap,
        ),
      ),
    );
    description = registerOutput<String?>('description');
    functions = registerOutput<List<AgentPlatformAgentFunction>?>(
      'functions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) =>
            pulumi.decodeObjectList(value, AgentPlatformAgentFunction.fromMap),
      ),
    );
    ifCase = registerOutput<String?>('ifCase');
    instruction = registerOutput<String>('instruction');
    k = registerOutput<int?>('k');
    knowledgeBaseUuids = registerOutput<List<String>?>(
      'knowledgeBaseUuids',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    knowledgeBases = registerOutput<List<AgentPlatformAgentKnowledgeBase>>(
      'knowledgeBases',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentKnowledgeBase.fromMap,
        ),
      ),
    );
    maxTokens = registerOutput<int?>('maxTokens');
    modelUuid = registerOutput<String>('modelUuid');
    models = registerOutput<List<AgentPlatformAgentModel>>(
      'models',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) =>
            pulumi.decodeObjectList(value, AgentPlatformAgentModel.fromMap),
      ),
    );
    name = registerOutput<String>('name');
    openAiApiKeys = registerOutput<List<AgentPlatformAgentOpenAiApiKey>?>(
      'openAiApiKeys',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentOpenAiApiKey.fromMap,
        ),
      ),
    );
    openAiKeyUuid = registerOutput<String?>('openAiKeyUuid');
    parentAgents = registerOutput<List<AgentPlatformAgentParentAgent>>(
      'parentAgents',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentParentAgent.fromMap,
        ),
      ),
    );
    projectId = registerOutput<String>('projectId');
    provideCitations = registerOutput<bool?>('provideCitations');
    region = registerOutput<String>('region');
    retrievalMethod = registerOutput<String?>('retrievalMethod');
    routeCreatedAt = registerOutput<String>('routeCreatedAt');
    routeCreatedBy = registerOutput<String?>('routeCreatedBy');
    routeName = registerOutput<String?>('routeName');
    routeUuid = registerOutput<String?>('routeUuid');
    tags = registerOutput<List<String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    temperature = registerOutput<double?>('temperature');
    templates = registerOutput<List<AgentPlatformAgentTemplate>?>(
      'templates',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) =>
            pulumi.decodeObjectList(value, AgentPlatformAgentTemplate.fromMap),
      ),
    );
    topP = registerOutput<double?>('topP');
    updatedAt = registerOutput<String>('updatedAt');
    url = registerOutput<String?>('url');
    userId = registerOutput<String?>('userId');
    workspaceUuid = registerOutput<String?>('workspaceUuid');
  }
}
