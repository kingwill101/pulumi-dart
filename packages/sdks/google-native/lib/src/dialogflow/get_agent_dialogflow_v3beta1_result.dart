// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_advanced_settings_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_agent_answer_feedback_settings_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_agent_gen_app_builder_settings_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_agent_git_integration_settings_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_speech_to_text_settings_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_text_to_speech_settings_response.dart';

/// Result data returned by getAgent.
class const GetAgentDialogflowV3beta1Result({
  /// Hierarchical advanced settings for this agent. The settings exposed at the lower level overrides the settings exposed at the higher level.
  final GoogleCloudDialogflowCxV3beta1AdvancedSettingsResponse?
  advancedSettings,

  /// Optional. Answer feedback collection settings.
  final GoogleCloudDialogflowCxV3beta1AgentAnswerFeedbackSettingsResponse?
  answerFeedbackSettings,

  /// The URI of the agent's avatar. Avatars are used throughout the Dialogflow console and in the self-hosted [Web Demo](https://cloud.google.com/dialogflow/docs/integrations/web-demo) integration.
  final String? avatarUri,

  /// Immutable. The default language of the agent as a language tag. See [Language Support](https://cloud.google.com/dialogflow/cx/docs/reference/language) for a list of the currently supported language codes. This field cannot be set by the Agents.UpdateAgent method.
  final String? defaultLanguageCode,

  /// The description of the agent. The maximum length is 500 characters. If exceeded, the request is rejected.
  final String? description,

  /// The human-readable name of the agent, unique within the location.
  final String? displayName,

  /// Indicates if automatic spell correction is enabled in detect intent requests.
  final bool? enableSpellCorrection,

  /// Indicates if stackdriver logging is enabled for the agent. Please use agent.advanced_settings instead.
  final bool? enableStackdriverLogging,

  /// Gen App Builder-related agent-level settings.
  final GoogleCloudDialogflowCxV3beta1AgentGenAppBuilderSettingsResponse?
  genAppBuilderSettings,

  /// Git integration settings for this agent.
  final GoogleCloudDialogflowCxV3beta1AgentGitIntegrationSettingsResponse?
  gitIntegrationSettings,

  /// Indicates whether the agent is locked for changes. If the agent is locked, modifications to the agent will be rejected except for RestoreAgent.
  final bool? locked,

  /// The unique identifier of the agent. Required for the Agents.UpdateAgent method. Agents.CreateAgent populates the name automatically. Format: `projects//locations//agents/`.
  final String? name,

  /// Name of the SecuritySettings reference for the agent. Format: `projects//locations//securitySettings/`.
  final String? securitySettings,

  /// Speech recognition related settings.
  final GoogleCloudDialogflowCxV3beta1SpeechToTextSettingsResponse?
  speechToTextSettings,

  /// Immutable. Name of the start flow in this agent. A start flow will be automatically created when the agent is created, and can only be deleted by deleting the agent. Format: `projects//locations//agents//flows/`.
  final String? startFlow,

  /// The list of all languages supported by the agent (except for the `default_language_code`).
  final List<String>? supportedLanguageCodes,

  /// Settings on instructing the speech synthesizer on how to generate the output audio content.
  final GoogleCloudDialogflowCxV3beta1TextToSpeechSettingsResponse?
  textToSpeechSettings,

  /// The time zone of the agent from the [time zone database](https://www.iana.org/time-zones), e.g., America/New_York, Europe/Paris.
  final String? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedSettings': ?advancedSettings?.toMap(),
      'answerFeedbackSettings': ?answerFeedbackSettings?.toMap(),
      'avatarUri': ?avatarUri,
      'defaultLanguageCode': ?defaultLanguageCode,
      'description': ?description,
      'displayName': ?displayName,
      'enableSpellCorrection': ?enableSpellCorrection,
      'enableStackdriverLogging': ?enableStackdriverLogging,
      'genAppBuilderSettings': ?genAppBuilderSettings?.toMap(),
      'gitIntegrationSettings': ?gitIntegrationSettings?.toMap(),
      'locked': ?locked,
      'name': ?name,
      'securitySettings': ?securitySettings,
      'speechToTextSettings': ?speechToTextSettings?.toMap(),
      'startFlow': ?startFlow,
      'supportedLanguageCodes': ?supportedLanguageCodes,
      'textToSpeechSettings': ?textToSpeechSettings?.toMap(),
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedSettings: pulumi.decodeNullableObject(
        map['advancedSettings'],
        GoogleCloudDialogflowCxV3beta1AdvancedSettingsResponse.fromMap,
      ),
      answerFeedbackSettings: pulumi.decodeNullableObject(
        map['answerFeedbackSettings'],
        GoogleCloudDialogflowCxV3beta1AgentAnswerFeedbackSettingsResponse
            .fromMap,
      ),
      avatarUri: pulumi.decodeOptional(map['avatarUri'], pulumi.decodeString),
      defaultLanguageCode: pulumi.decodeOptional(
        map['defaultLanguageCode'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      enableSpellCorrection: pulumi.decodeOptional(
        map['enableSpellCorrection'],
        pulumi.decodeBool,
      ),
      enableStackdriverLogging: pulumi.decodeOptional(
        map['enableStackdriverLogging'],
        pulumi.decodeBool,
      ),
      genAppBuilderSettings: pulumi.decodeNullableObject(
        map['genAppBuilderSettings'],
        GoogleCloudDialogflowCxV3beta1AgentGenAppBuilderSettingsResponse
            .fromMap,
      ),
      gitIntegrationSettings: pulumi.decodeNullableObject(
        map['gitIntegrationSettings'],
        GoogleCloudDialogflowCxV3beta1AgentGitIntegrationSettingsResponse
            .fromMap,
      ),
      locked: pulumi.decodeOptional(map['locked'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      securitySettings: pulumi.decodeOptional(
        map['securitySettings'],
        pulumi.decodeString,
      ),
      speechToTextSettings: pulumi.decodeNullableObject(
        map['speechToTextSettings'],
        GoogleCloudDialogflowCxV3beta1SpeechToTextSettingsResponse.fromMap,
      ),
      startFlow: pulumi.decodeOptional(map['startFlow'], pulumi.decodeString),
      supportedLanguageCodes: pulumi.decodeOptional(
        map['supportedLanguageCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      textToSpeechSettings: pulumi.decodeNullableObject(
        map['textToSpeechSettings'],
        GoogleCloudDialogflowCxV3beta1TextToSpeechSettingsResponse.fromMap,
      ),
      timeZone: pulumi.decodeOptional(map['timeZone'], pulumi.decodeString),
    );
  }
}
