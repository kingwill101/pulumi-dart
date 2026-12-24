// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gradientai_agent_agent_guardrail.dart';
import 'get_gradientai_agent_anthropic_api_key.dart';
import 'get_gradientai_agent_api_key.dart';
import 'get_gradientai_agent_api_key_info.dart';
import 'get_gradientai_agent_chatbot.dart';
import 'get_gradientai_agent_chatbot_identifier.dart';
import 'get_gradientai_agent_child_agent.dart';
import 'get_gradientai_agent_deployment.dart';
import 'get_gradientai_agent_function.dart';
import 'get_gradientai_agent_knowledge_base.dart';
import 'get_gradientai_agent_model.dart';
import 'get_gradientai_agent_open_ai_api_key.dart';
import 'get_gradientai_agent_parent_agent.dart';
import 'get_gradientai_agent_template.dart';

/// Result data returned by getGradientaiAgent.
class const GetGradientaiAgentResult({
  final List<GetGradientaiAgentAgentGuardrail>? agentGuardrails,
  final String? agentId,
  final List<GetGradientaiAgentAnthropicApiKey>? anthropicApiKeys,
  final List<GetGradientaiAgentApiKeyInfo>? apiKeyInfos,
  final List<GetGradientaiAgentApiKey>? apiKeys,
  final List<GetGradientaiAgentChatbotIdentifier>? chatbotIdentifiers,
  final List<GetGradientaiAgentChatbot>? chatbots,
  final List<GetGradientaiAgentChildAgent>? childAgents,
  final String? createdAt,
  final List<GetGradientaiAgentDeployment>? deployments,
  final String? description,
  final List<GetGradientaiAgentFunction>? functions,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? ifCase,
  final String? instruction,
  final int? k,
  final List<GetGradientaiAgentKnowledgeBase>? knowledgeBases,
  final int? maxTokens,
  final String? modelUuid,
  final List<GetGradientaiAgentModel>? models,
  final String? name,
  final List<GetGradientaiAgentOpenAiApiKey>? openAiApiKeys,
  final List<GetGradientaiAgentParentAgent>? parentAgents,
  final String? projectId,
  final String? region,
  final String? retrievalMethod,
  final String? routeCreatedAt,
  final String? routeCreatedBy,
  final String? routeName,
  final String? routeUuid,
  final List<String>? tags,
  final double? temperature,
  final List<GetGradientaiAgentTemplate>? templates,
  final double? topP,
  final String? updatedAt,
  final String? url,
  final String? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentGuardrails': ?switch (agentGuardrails) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiAgentAgentGuardrail,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'agentId': ?agentId,
      'anthropicApiKeys': ?switch (anthropicApiKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiAgentAnthropicApiKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'apiKeyInfos': ?switch (apiKeyInfos) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiAgentApiKeyInfo,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'apiKeys': ?switch (apiKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiAgentApiKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'chatbotIdentifiers': ?switch (chatbotIdentifiers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiAgentChatbotIdentifier,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'chatbots': ?switch (chatbots) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiAgentChatbot,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'childAgents': ?switch (childAgents) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiAgentChildAgent,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createdAt': ?createdAt,
      'deployments': ?switch (deployments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiAgentDeployment,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'functions': ?switch (functions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiAgentFunction,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'ifCase': ?ifCase,
      'instruction': ?instruction,
      'k': ?k,
      'knowledgeBases': ?switch (knowledgeBases) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiAgentKnowledgeBase,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'maxTokens': ?maxTokens,
      'modelUuid': ?modelUuid,
      'models': ?switch (models) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiAgentModel,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'openAiApiKeys': ?switch (openAiApiKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiAgentOpenAiApiKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'parentAgents': ?switch (parentAgents) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiAgentParentAgent,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'projectId': ?projectId,
      'region': ?region,
      'retrievalMethod': ?retrievalMethod,
      'routeCreatedAt': ?routeCreatedAt,
      'routeCreatedBy': ?routeCreatedBy,
      'routeName': ?routeName,
      'routeUuid': ?routeUuid,
      'tags': ?tags,
      'temperature': ?temperature,
      'templates': ?switch (templates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiAgentTemplate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'topP': ?topP,
      'updatedAt': ?updatedAt,
      'url': ?url,
      'userId': ?userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentGuardrails: pulumi.decodeOptional(
        map['agentGuardrails'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentAgentGuardrail.fromMap,
        ),
      ),
      agentId: pulumi.decodeOptional(map['agentId'], pulumi.decodeString),
      anthropicApiKeys: pulumi.decodeOptional(
        map['anthropicApiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentAnthropicApiKey.fromMap,
        ),
      ),
      apiKeyInfos: pulumi.decodeOptional(
        map['apiKeyInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentApiKeyInfo.fromMap,
        ),
      ),
      apiKeys: pulumi.decodeOptional(
        map['apiKeys'],
        (value) =>
            pulumi.decodeObjectList(value, GetGradientaiAgentApiKey.fromMap),
      ),
      chatbotIdentifiers: pulumi.decodeOptional(
        map['chatbotIdentifiers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentChatbotIdentifier.fromMap,
        ),
      ),
      chatbots: pulumi.decodeOptional(
        map['chatbots'],
        (value) =>
            pulumi.decodeObjectList(value, GetGradientaiAgentChatbot.fromMap),
      ),
      childAgents: pulumi.decodeOptional(
        map['childAgents'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentChildAgent.fromMap,
        ),
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      deployments: pulumi.decodeOptional(
        map['deployments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentDeployment.fromMap,
        ),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      functions: pulumi.decodeOptional(
        map['functions'],
        (value) =>
            pulumi.decodeObjectList(value, GetGradientaiAgentFunction.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ifCase: pulumi.decodeOptional(map['ifCase'], pulumi.decodeString),
      instruction: pulumi.decodeOptional(
        map['instruction'],
        pulumi.decodeString,
      ),
      k: pulumi.decodeOptional(map['k'], pulumi.decodeInt),
      knowledgeBases: pulumi.decodeOptional(
        map['knowledgeBases'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentKnowledgeBase.fromMap,
        ),
      ),
      maxTokens: pulumi.decodeOptional(map['maxTokens'], pulumi.decodeInt),
      modelUuid: pulumi.decodeOptional(map['modelUuid'], pulumi.decodeString),
      models: pulumi.decodeOptional(
        map['models'],
        (value) =>
            pulumi.decodeObjectList(value, GetGradientaiAgentModel.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      openAiApiKeys: pulumi.decodeOptional(
        map['openAiApiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentOpenAiApiKey.fromMap,
        ),
      ),
      parentAgents: pulumi.decodeOptional(
        map['parentAgents'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentParentAgent.fromMap,
        ),
      ),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      retrievalMethod: pulumi.decodeOptional(
        map['retrievalMethod'],
        pulumi.decodeString,
      ),
      routeCreatedAt: pulumi.decodeOptional(
        map['routeCreatedAt'],
        pulumi.decodeString,
      ),
      routeCreatedBy: pulumi.decodeOptional(
        map['routeCreatedBy'],
        pulumi.decodeString,
      ),
      routeName: pulumi.decodeOptional(map['routeName'], pulumi.decodeString),
      routeUuid: pulumi.decodeOptional(map['routeUuid'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      temperature: pulumi.decodeOptional(
        map['temperature'],
        pulumi.decodeNumber,
      ),
      templates: pulumi.decodeOptional(
        map['templates'],
        (value) =>
            pulumi.decodeObjectList(value, GetGradientaiAgentTemplate.fromMap),
      ),
      topP: pulumi.decodeOptional(map['topP'], pulumi.decodeNumber),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
      userId: pulumi.decodeOptional(map['userId'], pulumi.decodeString),
    );
  }
}
