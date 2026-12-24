// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_advanced_settings.dart';
import 'google_cloud_dialogflow_cx_v3beta1_agent_answer_feedback_settings.dart';
import 'google_cloud_dialogflow_cx_v3beta1_agent_gen_app_builder_settings.dart';
import 'google_cloud_dialogflow_cx_v3beta1_agent_git_integration_settings.dart';
import 'google_cloud_dialogflow_cx_v3beta1_speech_to_text_settings.dart';
import 'google_cloud_dialogflow_cx_v3beta1_text_to_speech_settings.dart';

/// {@template pulumi_dialogflow_v3beta1_agent_dialogflow_v3beta1_args_doc}
/// The set of arguments for Agent.
/// {@endtemplate}
/// {@macro pulumi_dialogflow_v3beta1_agent_dialogflow_v3beta1_args_doc}
class const AgentDialogflowV3beta1Args({
  /// Hierarchical advanced settings for this agent. The settings exposed at the lower level overrides the settings exposed at the higher level.
  final pulumi.Input<GoogleCloudDialogflowCxV3beta1AdvancedSettings?>?
  advancedSettings,

  /// Optional. Answer feedback collection settings.
  final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1AgentAnswerFeedbackSettings?
  >?
  answerFeedbackSettings,

  /// The URI of the agent's avatar. Avatars are used throughout the Dialogflow console and in the self-hosted [Web Demo](https://cloud.google.com/dialogflow/docs/integrations/web-demo) integration.
  final pulumi.Input<String?>? avatarUri,

  /// Immutable. The default language of the agent as a language tag. See [Language Support](https://cloud.google.com/dialogflow/cx/docs/reference/language) for a list of the currently supported language codes. This field cannot be set by the Agents.UpdateAgent method.
  required final pulumi.Input<String> defaultLanguageCode,

  /// The description of the agent. The maximum length is 500 characters. If exceeded, the request is rejected.
  final pulumi.Input<String?>? description,

  /// The human-readable name of the agent, unique within the location.
  required final pulumi.Input<String> displayName,

  /// Indicates if automatic spell correction is enabled in detect intent requests.
  final pulumi.Input<bool?>? enableSpellCorrection,

  /// Indicates if stackdriver logging is enabled for the agent. Please use agent.advanced_settings instead.
  final pulumi.Input<bool?>? enableStackdriverLogging,

  /// Gen App Builder-related agent-level settings.
  final pulumi.Input<GoogleCloudDialogflowCxV3beta1AgentGenAppBuilderSettings?>?
  genAppBuilderSettings,

  /// Git integration settings for this agent.
  final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1AgentGitIntegrationSettings?
  >?
  gitIntegrationSettings,
  final pulumi.Input<String?>? location,

  /// Indicates whether the agent is locked for changes. If the agent is locked, modifications to the agent will be rejected except for RestoreAgent.
  final pulumi.Input<bool?>? locked,

  /// The unique identifier of the agent. Required for the Agents.UpdateAgent method. Agents.CreateAgent populates the name automatically. Format: `projects//locations//agents/`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Name of the SecuritySettings reference for the agent. Format: `projects//locations//securitySettings/`.
  final pulumi.Input<String?>? securitySettings,

  /// Speech recognition related settings.
  final pulumi.Input<GoogleCloudDialogflowCxV3beta1SpeechToTextSettings?>?
  speechToTextSettings,

  /// Immutable. Name of the start flow in this agent. A start flow will be automatically created when the agent is created, and can only be deleted by deleting the agent. Format: `projects//locations//agents//flows/`.
  final pulumi.Input<String?>? startFlow,

  /// The list of all languages supported by the agent (except for the `default_language_code`).
  final pulumi.Input<List<String>?>? supportedLanguageCodes,

  /// Settings on instructing the speech synthesizer on how to generate the output audio content.
  final pulumi.Input<GoogleCloudDialogflowCxV3beta1TextToSpeechSettings?>?
  textToSpeechSettings,

  /// The time zone of the agent from the [time zone database](https://www.iana.org/time-zones), e.g., America/New_York, Europe/Paris.
  required final pulumi.Input<String> timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1AdvancedSettings,
            Map<String, dynamic>
          >(advancedSettings, (value) => value.toMap()),
      'answerFeedbackSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1AgentAnswerFeedbackSettings,
            Map<String, dynamic>
          >(answerFeedbackSettings, (value) => value.toMap()),
      'avatarUri': ?avatarUri,
      'defaultLanguageCode': defaultLanguageCode,
      'description': ?description,
      'displayName': displayName,
      'enableSpellCorrection': ?enableSpellCorrection,
      'enableStackdriverLogging': ?enableStackdriverLogging,
      'genAppBuilderSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1AgentGenAppBuilderSettings,
            Map<String, dynamic>
          >(genAppBuilderSettings, (value) => value.toMap()),
      'gitIntegrationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1AgentGitIntegrationSettings,
            Map<String, dynamic>
          >(gitIntegrationSettings, (value) => value.toMap()),
      'location': ?location,
      'locked': ?locked,
      'name': ?name,
      'project': ?project,
      'securitySettings': ?securitySettings,
      'speechToTextSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1SpeechToTextSettings,
            Map<String, dynamic>
          >(speechToTextSettings, (value) => value.toMap()),
      'startFlow': ?startFlow,
      'supportedLanguageCodes': ?supportedLanguageCodes,
      'textToSpeechSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1TextToSpeechSettings,
            Map<String, dynamic>
          >(textToSpeechSettings, (value) => value.toMap()),
      'timeZone': timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedSettings: pulumi.decodeOptionalObjectInput(
        map['advancedSettings'],
        GoogleCloudDialogflowCxV3beta1AdvancedSettings.fromMap,
      ),
      answerFeedbackSettings: pulumi.decodeOptionalObjectInput(
        map['answerFeedbackSettings'],
        GoogleCloudDialogflowCxV3beta1AgentAnswerFeedbackSettings.fromMap,
      ),
      avatarUri: pulumi.decodeOptionalInput(
        map['avatarUri'],
        pulumi.decodeString,
      ),
      defaultLanguageCode: pulumi.decodeInput(
        map['defaultLanguageCode'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enableSpellCorrection: pulumi.decodeOptionalInput(
        map['enableSpellCorrection'],
        pulumi.decodeBool,
      ),
      enableStackdriverLogging: pulumi.decodeOptionalInput(
        map['enableStackdriverLogging'],
        pulumi.decodeBool,
      ),
      genAppBuilderSettings: pulumi.decodeOptionalObjectInput(
        map['genAppBuilderSettings'],
        GoogleCloudDialogflowCxV3beta1AgentGenAppBuilderSettings.fromMap,
      ),
      gitIntegrationSettings: pulumi.decodeOptionalObjectInput(
        map['gitIntegrationSettings'],
        GoogleCloudDialogflowCxV3beta1AgentGitIntegrationSettings.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      locked: pulumi.decodeOptionalInput(map['locked'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      securitySettings: pulumi.decodeOptionalInput(
        map['securitySettings'],
        pulumi.decodeString,
      ),
      speechToTextSettings: pulumi.decodeOptionalObjectInput(
        map['speechToTextSettings'],
        GoogleCloudDialogflowCxV3beta1SpeechToTextSettings.fromMap,
      ),
      startFlow: pulumi.decodeOptionalInput(
        map['startFlow'],
        pulumi.decodeString,
      ),
      supportedLanguageCodes: pulumi.decodeOptionalInput(
        map['supportedLanguageCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      textToSpeechSettings: pulumi.decodeOptionalObjectInput(
        map['textToSpeechSettings'],
        GoogleCloudDialogflowCxV3beta1TextToSpeechSettings.fromMap,
      ),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
    );
  }
}
