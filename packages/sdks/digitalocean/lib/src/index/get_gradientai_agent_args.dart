// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gradientai_agent_agent_guardrail.dart';
import 'get_gradientai_agent_anthropic_api_key.dart';
import 'get_gradientai_agent_api_key.dart';
import 'get_gradientai_agent_api_key_info.dart';
import 'get_gradientai_agent_chatbot.dart';
import 'get_gradientai_agent_chatbot_identifier.dart';
import 'get_gradientai_agent_deployment.dart';
import 'get_gradientai_agent_function.dart';
import 'get_gradientai_agent_knowledge_base.dart';
import 'get_gradientai_agent_model.dart';
import 'get_gradientai_agent_open_ai_api_key.dart';
import 'get_gradientai_agent_template.dart';

/// {@template pulumi_index_get_gradientai_agent_get_gradientai_agent_args_doc}
/// Arguments for getGradientaiAgent.
/// {@endtemplate}
/// {@macro pulumi_index_get_gradientai_agent_get_gradientai_agent_args_doc}
class const GetGradientaiAgentArgs({
  final pulumi.Input<List<GetGradientaiAgentAgentGuardrail>?>? agentGuardrails,
  required final pulumi.Input<String> agentId,
  final pulumi.Input<List<GetGradientaiAgentAnthropicApiKey>?>?
  anthropicApiKeys,
  final pulumi.Input<List<GetGradientaiAgentApiKeyInfo>?>? apiKeyInfos,
  final pulumi.Input<List<GetGradientaiAgentApiKey>?>? apiKeys,
  final pulumi.Input<List<GetGradientaiAgentChatbotIdentifier>?>?
  chatbotIdentifiers,
  final pulumi.Input<List<GetGradientaiAgentChatbot>?>? chatbots,
  final pulumi.Input<List<GetGradientaiAgentDeployment>?>? deployments,
  final pulumi.Input<String?>? description,
  final pulumi.Input<List<GetGradientaiAgentFunction>?>? functions,
  final pulumi.Input<String?>? ifCase,
  final pulumi.Input<int?>? k,
  final pulumi.Input<List<GetGradientaiAgentKnowledgeBase>?>? knowledgeBases,
  final pulumi.Input<int?>? maxTokens,
  final pulumi.Input<List<GetGradientaiAgentModel>?>? models,
  final pulumi.Input<List<GetGradientaiAgentOpenAiApiKey>?>? openAiApiKeys,
  final pulumi.Input<String?>? retrievalMethod,
  final pulumi.Input<String?>? routeCreatedBy,
  final pulumi.Input<String?>? routeName,
  final pulumi.Input<String?>? routeUuid,
  final pulumi.Input<List<String>?>? tags,
  final pulumi.Input<double?>? temperature,
  final pulumi.Input<List<GetGradientaiAgentTemplate>?>? templates,
  final pulumi.Input<double?>? topP,
  final pulumi.Input<String?>? url,
  final pulumi.Input<String?>? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentGuardrails':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentAgentGuardrail>,
            List<Map<String, dynamic>>
          >(
            agentGuardrails,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentAgentGuardrail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'agentId': agentId,
      'anthropicApiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentAnthropicApiKey>,
            List<Map<String, dynamic>>
          >(
            anthropicApiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentAnthropicApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeyInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentApiKeyInfo>,
            List<Map<String, dynamic>>
          >(
            apiKeyInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentApiKeyInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentApiKey>,
            List<Map<String, dynamic>>
          >(
            apiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentApiKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbotIdentifiers':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentChatbotIdentifier>,
            List<Map<String, dynamic>>
          >(
            chatbotIdentifiers,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentChatbotIdentifier,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'chatbots':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentChatbot>,
            List<Map<String, dynamic>>
          >(
            chatbots,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentChatbot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deployments':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentDeployment>,
            List<Map<String, dynamic>>
          >(
            deployments,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentDeployment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'functions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentFunction>,
            List<Map<String, dynamic>>
          >(
            functions,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentFunction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ifCase': ?ifCase,
      'k': ?k,
      'knowledgeBases':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentKnowledgeBase>,
            List<Map<String, dynamic>>
          >(
            knowledgeBases,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentKnowledgeBase,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxTokens': ?maxTokens,
      'models':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentModel>,
            List<Map<String, dynamic>>
          >(
            models,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentModel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'openAiApiKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentOpenAiApiKey>,
            List<Map<String, dynamic>>
          >(
            openAiApiKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentOpenAiApiKey,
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
            List<GetGradientaiAgentTemplate>,
            List<Map<String, dynamic>>
          >(
            templates,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentTemplate,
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
          GetGradientaiAgentAgentGuardrail.fromMap,
        ),
      ),
      agentId: pulumi.decodeInput(map['agentId'], pulumi.decodeString),
      anthropicApiKeys: pulumi.decodeOptionalInput(
        map['anthropicApiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentAnthropicApiKey.fromMap,
        ),
      ),
      apiKeyInfos: pulumi.decodeOptionalInput(
        map['apiKeyInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentApiKeyInfo.fromMap,
        ),
      ),
      apiKeys: pulumi.decodeOptionalInput(
        map['apiKeys'],
        (value) =>
            pulumi.decodeObjectList(value, GetGradientaiAgentApiKey.fromMap),
      ),
      chatbotIdentifiers: pulumi.decodeOptionalInput(
        map['chatbotIdentifiers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentChatbotIdentifier.fromMap,
        ),
      ),
      chatbots: pulumi.decodeOptionalInput(
        map['chatbots'],
        (value) =>
            pulumi.decodeObjectList(value, GetGradientaiAgentChatbot.fromMap),
      ),
      deployments: pulumi.decodeOptionalInput(
        map['deployments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentDeployment.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      functions: pulumi.decodeOptionalInput(
        map['functions'],
        (value) =>
            pulumi.decodeObjectList(value, GetGradientaiAgentFunction.fromMap),
      ),
      ifCase: pulumi.decodeOptionalInput(map['ifCase'], pulumi.decodeString),
      k: pulumi.decodeOptionalInput(map['k'], pulumi.decodeInt),
      knowledgeBases: pulumi.decodeOptionalInput(
        map['knowledgeBases'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentKnowledgeBase.fromMap,
        ),
      ),
      maxTokens: pulumi.decodeOptionalInput(map['maxTokens'], pulumi.decodeInt),
      models: pulumi.decodeOptionalInput(
        map['models'],
        (value) =>
            pulumi.decodeObjectList(value, GetGradientaiAgentModel.fromMap),
      ),
      openAiApiKeys: pulumi.decodeOptionalInput(
        map['openAiApiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentOpenAiApiKey.fromMap,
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
        (value) =>
            pulumi.decodeObjectList(value, GetGradientaiAgentTemplate.fromMap),
      ),
      topP: pulumi.decodeOptionalInput(map['topP'], pulumi.decodeNumber),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
    );
  }
}
