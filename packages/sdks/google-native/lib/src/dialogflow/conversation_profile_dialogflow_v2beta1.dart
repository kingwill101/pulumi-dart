import 'package:pulumi/pulumi.dart' as pulumi;

import 'conversation_profile_dialogflow_v2beta1_args.dart';
import 'google_cloud_dialogflow_v2beta1_automated_agent_config_response.dart';
import 'google_cloud_dialogflow_v2beta1_human_agent_assistant_config_response.dart';
import 'google_cloud_dialogflow_v2beta1_human_agent_handoff_config_response.dart';
import 'google_cloud_dialogflow_v2beta1_logging_config_response.dart';
import 'google_cloud_dialogflow_v2beta1_notification_config_response.dart';
import 'google_cloud_dialogflow_v2beta1_speech_to_text_config_response.dart';
import 'google_cloud_dialogflow_v2beta1_synthesize_speech_config_response.dart';

/// Creates a conversation profile in the specified project. ConversationProfile.CreateTime and ConversationProfile.UpdateTime aren't populated in the response. You can retrieve them via GetConversationProfile API.
class ConversationProfileDialogflowV2beta1 extends pulumi.CustomResource {
  /// Configuration for an automated agent to use with this profile.
  late final pulumi.Output<
    GoogleCloudDialogflowV2beta1AutomatedAgentConfigResponse
  >
  automatedAgentConfig;

  /// Create time of the conversation profile.
  late final pulumi.Output<String> createTime;

  /// Human readable name for this profile. Max length 1024 bytes.
  late final pulumi.Output<String> displayName;

  /// Configuration for agent assistance to use with this profile.
  late final pulumi.Output<
    GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigResponse
  >
  humanAgentAssistantConfig;

  /// Configuration for connecting to a live agent. Currently, this feature is not general available, please contact Google to get access.
  late final pulumi.Output<
    GoogleCloudDialogflowV2beta1HumanAgentHandoffConfigResponse
  >
  humanAgentHandoffConfig;

  /// Language code for the conversation profile. If not specified, the language is en-US. Language at ConversationProfile should be set for all non en-us languages. This should be a [BCP-47](https://www.rfc-editor.org/rfc/bcp/bcp47.txt) language tag. Example: "en-US".
  late final pulumi.Output<String> languageCode;
  late final pulumi.Output<String> location;

  /// Configuration for logging conversation lifecycle events.
  late final pulumi.Output<GoogleCloudDialogflowV2beta1LoggingConfigResponse>
  loggingConfig;

  /// The unique identifier of this conversation profile. Format: `projects//locations//conversationProfiles/`.
  late final pulumi.Output<String> name;

  /// Configuration for publishing new message events. Event will be sent in format of ConversationEvent
  late final pulumi.Output<
    GoogleCloudDialogflowV2beta1NotificationConfigResponse
  >
  newMessageEventNotificationConfig;

  /// Configuration for publishing conversation lifecycle events.
  late final pulumi.Output<
    GoogleCloudDialogflowV2beta1NotificationConfigResponse
  >
  notificationConfig;
  late final pulumi.Output<String> project;

  /// Name of the CX SecuritySettings reference for the agent. Format: `projects//locations//securitySettings/`.
  late final pulumi.Output<String> securitySettings;

  /// Settings for speech transcription.
  late final pulumi.Output<
    GoogleCloudDialogflowV2beta1SpeechToTextConfigResponse
  >
  sttConfig;

  /// The time zone of this conversational profile from the [time zone database](https://www.iana.org/time-zones), e.g., America/New_York, Europe/Paris. Defaults to America/New_York.
  late final pulumi.Output<String> timeZone;

  /// Configuration for Text-to-Speech synthesization. Used by Phone Gateway to specify synthesization options. If agent defines synthesization options as well, agent settings overrides the option here.
  late final pulumi.Output<
    GoogleCloudDialogflowV2beta1SynthesizeSpeechConfigResponse
  >
  ttsConfig;

  /// Update time of the conversation profile.
  late final pulumi.Output<String> updateTime;

  /// Creates a new [ConversationProfileDialogflowV2beta1].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ConversationProfileDialogflowV2beta1]. {@macro pulumi_dialogflow_v2beta1_conversation_profile_dialogflow_v2beta1_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ConversationProfileDialogflowV2beta1(
    String name, {
    ConversationProfileDialogflowV2beta1Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:dialogflow/v2beta1:ConversationProfile',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['location', 'project'],
         ).merge(options),
       ) {
    automatedAgentConfig =
        registerOutput<
          GoogleCloudDialogflowV2beta1AutomatedAgentConfigResponse
        >(
          'automatedAgentConfig',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDialogflowV2beta1AutomatedAgentConfigResponse.fromMap,
          ),
        );
    createTime = registerOutput<String>('createTime');
    displayName = registerOutput<String>('displayName');
    humanAgentAssistantConfig =
        registerOutput<
          GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigResponse
        >(
          'humanAgentAssistantConfig',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigResponse
                .fromMap,
          ),
        );
    humanAgentHandoffConfig =
        registerOutput<
          GoogleCloudDialogflowV2beta1HumanAgentHandoffConfigResponse
        >(
          'humanAgentHandoffConfig',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDialogflowV2beta1HumanAgentHandoffConfigResponse.fromMap,
          ),
        );
    languageCode = registerOutput<String>('languageCode');
    location = registerOutput<String>('location');
    loggingConfig =
        registerOutput<GoogleCloudDialogflowV2beta1LoggingConfigResponse>(
          'loggingConfig',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDialogflowV2beta1LoggingConfigResponse.fromMap,
          ),
        );
    this.name = registerOutput<String>('name');
    newMessageEventNotificationConfig =
        registerOutput<GoogleCloudDialogflowV2beta1NotificationConfigResponse>(
          'newMessageEventNotificationConfig',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDialogflowV2beta1NotificationConfigResponse.fromMap,
          ),
        );
    notificationConfig =
        registerOutput<GoogleCloudDialogflowV2beta1NotificationConfigResponse>(
          'notificationConfig',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDialogflowV2beta1NotificationConfigResponse.fromMap,
          ),
        );
    project = registerOutput<String>('project');
    securitySettings = registerOutput<String>('securitySettings');
    sttConfig =
        registerOutput<GoogleCloudDialogflowV2beta1SpeechToTextConfigResponse>(
          'sttConfig',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDialogflowV2beta1SpeechToTextConfigResponse.fromMap,
          ),
        );
    timeZone = registerOutput<String>('timeZone');
    ttsConfig =
        registerOutput<
          GoogleCloudDialogflowV2beta1SynthesizeSpeechConfigResponse
        >(
          'ttsConfig',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDialogflowV2beta1SynthesizeSpeechConfigResponse.fromMap,
          ),
        );
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [ConversationProfileDialogflowV2beta1] resource.
  ConversationProfileDialogflowV2beta1.reference(String urn)
    : super(
        'google-native:dialogflow/v2beta1:ConversationProfile',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    automatedAgentConfig =
        registerOutput<
          GoogleCloudDialogflowV2beta1AutomatedAgentConfigResponse
        >(
          'automatedAgentConfig',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDialogflowV2beta1AutomatedAgentConfigResponse.fromMap,
          ),
        );
    createTime = registerOutput<String>('createTime');
    displayName = registerOutput<String>('displayName');
    humanAgentAssistantConfig =
        registerOutput<
          GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigResponse
        >(
          'humanAgentAssistantConfig',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigResponse
                .fromMap,
          ),
        );
    humanAgentHandoffConfig =
        registerOutput<
          GoogleCloudDialogflowV2beta1HumanAgentHandoffConfigResponse
        >(
          'humanAgentHandoffConfig',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDialogflowV2beta1HumanAgentHandoffConfigResponse.fromMap,
          ),
        );
    languageCode = registerOutput<String>('languageCode');
    location = registerOutput<String>('location');
    loggingConfig =
        registerOutput<GoogleCloudDialogflowV2beta1LoggingConfigResponse>(
          'loggingConfig',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDialogflowV2beta1LoggingConfigResponse.fromMap,
          ),
        );
    name = registerOutput<String>('name');
    newMessageEventNotificationConfig =
        registerOutput<GoogleCloudDialogflowV2beta1NotificationConfigResponse>(
          'newMessageEventNotificationConfig',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDialogflowV2beta1NotificationConfigResponse.fromMap,
          ),
        );
    notificationConfig =
        registerOutput<GoogleCloudDialogflowV2beta1NotificationConfigResponse>(
          'notificationConfig',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDialogflowV2beta1NotificationConfigResponse.fromMap,
          ),
        );
    project = registerOutput<String>('project');
    securitySettings = registerOutput<String>('securitySettings');
    sttConfig =
        registerOutput<GoogleCloudDialogflowV2beta1SpeechToTextConfigResponse>(
          'sttConfig',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDialogflowV2beta1SpeechToTextConfigResponse.fromMap,
          ),
        );
    timeZone = registerOutput<String>('timeZone');
    ttsConfig =
        registerOutput<
          GoogleCloudDialogflowV2beta1SynthesizeSpeechConfigResponse
        >(
          'ttsConfig',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDialogflowV2beta1SynthesizeSpeechConfigResponse.fromMap,
          ),
        );
    updateTime = registerOutput<String>('updateTime');
  }
}
