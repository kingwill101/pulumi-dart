// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_agent_agent_guardrail.dart';
import 'get_agent_platform_agent_anthropic_api_key.dart';
import 'get_agent_platform_agent_api_key.dart';
import 'get_agent_platform_agent_api_key_info.dart';
import 'get_agent_platform_agent_chatbot.dart';
import 'get_agent_platform_agent_chatbot_identifier.dart';
import 'get_agent_platform_agent_deployment.dart';
import 'get_agent_platform_agent_function.dart';
import 'get_agent_platform_agent_knowledge_base.dart';
import 'get_agent_platform_agent_model.dart';
import 'get_agent_platform_agent_open_ai_api_key.dart';
import 'get_agent_platform_agent_template.dart';

/// {@template pulumi_index_get_agent_platform_agent_get_agent_platform_agent_args_doc}
/// Arguments for getAgentPlatformAgent.
/// {@endtemplate}
/// {@macro pulumi_index_get_agent_platform_agent_get_agent_platform_agent_args_doc}
class const GetAgentPlatformAgentArgs({
  final pulumi.Input<List<GetAgentPlatformAgentAgentGuardrail>?>?
  agentGuardrails,
  required final pulumi.Input<String> agentId,
  final pulumi.Input<List<GetAgentPlatformAgentAnthropicApiKey>?>?
  anthropicApiKeys,
  final pulumi.Input<List<GetAgentPlatformAgentApiKeyInfo>?>? apiKeyInfos,
  final pulumi.Input<List<GetAgentPlatformAgentApiKey>?>? apiKeys,
  final pulumi.Input<List<GetAgentPlatformAgentChatbotIdentifier>?>?
  chatbotIdentifiers,
  final pulumi.Input<List<GetAgentPlatformAgentChatbot>?>? chatbots,
  final pulumi.Input<List<GetAgentPlatformAgentDeployment>?>? deployments,
  final pulumi.Input<String?>? description,
  final pulumi.Input<List<GetAgentPlatformAgentFunction>?>? functions,
  final pulumi.Input<String?>? ifCase,
  final pulumi.Input<int?>? k,
  final pulumi.Input<List<GetAgentPlatformAgentKnowledgeBase>?>? knowledgeBases,
  final pulumi.Input<int?>? maxTokens,
  final pulumi.Input<List<GetAgentPlatformAgentModel>?>? models,
  final pulumi.Input<List<GetAgentPlatformAgentOpenAiApiKey>?>? openAiApiKeys,
  final pulumi.Input<String?>? retrievalMethod,
  final pulumi.Input<String?>? routeCreatedBy,
  final pulumi.Input<String?>? routeName,
  final pulumi.Input<String?>? routeUuid,
  final pulumi.Input<List<String>?>? tags,
  final pulumi.Input<double?>? temperature,
  final pulumi.Input<List<GetAgentPlatformAgentTemplate>?>? templates,
  final pulumi.Input<double?>? topP,
  final pulumi.Input<String?>? url,
  final pulumi.Input<String?>? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentGuardrails':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentAgentGuardrail>,
            List<Map<String, dynamic>>
          >(
            agentGuardrails,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentAgentGuardrail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'agentId': agentId,
      'anthropicApiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentAnthropicApiKey>,
            List<Map<String, dynamic>>
          >(
            anthropicApiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentAnthropicApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeyInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentApiKeyInfo>,
            List<Map<String, dynamic>>
          >(
            apiKeyInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentApiKeyInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentApiKey>,
            List<Map<String, dynamic>>
          >(
            apiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbotIdentifiers':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentChatbotIdentifier>,
            List<Map<String, dynamic>>
          >(
            chatbotIdentifiers,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentChatbotIdentifier,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbots':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentChatbot>,
            List<Map<String, dynamic>>
          >(
            chatbots,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentChatbot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deployments':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentDeployment>,
            List<Map<String, dynamic>>
          >(
            deployments,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentDeployment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'functions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentFunction>,
            List<Map<String, dynamic>>
          >(
            functions,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentFunction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ifCase': ?ifCase,
      'k': ?k,
      'knowledgeBases':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentKnowledgeBase>,
            List<Map<String, dynamic>>
          >(
            knowledgeBases,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentKnowledgeBase,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxTokens': ?maxTokens,
      'models':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentModel>,
            List<Map<String, dynamic>>
          >(
            models,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentModel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'openAiApiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentOpenAiApiKey>,
            List<Map<String, dynamic>>
          >(
            openAiApiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentOpenAiApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'retrievalMethod': ?retrievalMethod,
      'routeCreatedBy': ?routeCreatedBy,
      'routeName': ?routeName,
      'routeUuid': ?routeUuid,
      'tags': ?tags,
      'temperature': ?temperature,
      'templates':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentTemplate>,
            List<Map<String, dynamic>>
          >(
            templates,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentTemplate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'topP': ?topP,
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
          GetAgentPlatformAgentAgentGuardrail.fromMap,
        ),
      ),
      agentId: pulumi.decodeInput(map['agentId'], pulumi.decodeString),
      anthropicApiKeys: pulumi.decodeOptionalInput(
        map['anthropicApiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentAnthropicApiKey.fromMap,
        ),
      ),
      apiKeyInfos: pulumi.decodeOptionalInput(
        map['apiKeyInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentApiKeyInfo.fromMap,
        ),
      ),
      apiKeys: pulumi.decodeOptionalInput(
        map['apiKeys'],
        (value) =>
            pulumi.decodeObjectList(value, GetAgentPlatformAgentApiKey.fromMap),
      ),
      chatbotIdentifiers: pulumi.decodeOptionalInput(
        map['chatbotIdentifiers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentChatbotIdentifier.fromMap,
        ),
      ),
      chatbots: pulumi.decodeOptionalInput(
        map['chatbots'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentChatbot.fromMap,
        ),
      ),
      deployments: pulumi.decodeOptionalInput(
        map['deployments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentDeployment.fromMap,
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
          GetAgentPlatformAgentFunction.fromMap,
        ),
      ),
      ifCase: pulumi.decodeOptionalInput(map['ifCase'], pulumi.decodeString),
      k: pulumi.decodeOptionalInput(map['k'], pulumi.decodeInt),
      knowledgeBases: pulumi.decodeOptionalInput(
        map['knowledgeBases'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentKnowledgeBase.fromMap,
        ),
      ),
      maxTokens: pulumi.decodeOptionalInput(map['maxTokens'], pulumi.decodeInt),
      models: pulumi.decodeOptionalInput(
        map['models'],
        (value) =>
            pulumi.decodeObjectList(value, GetAgentPlatformAgentModel.fromMap),
      ),
      openAiApiKeys: pulumi.decodeOptionalInput(
        map['openAiApiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentOpenAiApiKey.fromMap,
        ),
      ),
      retrievalMethod: pulumi.decodeOptionalInput(
        map['retrievalMethod'],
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
          GetAgentPlatformAgentTemplate.fromMap,
        ),
      ),
      topP: pulumi.decodeOptionalInput(map['topP'], pulumi.decodeNumber),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
    );
  }
}
