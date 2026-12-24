// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conversation_profile_automated_agent_config.dart';
import 'conversation_profile_human_agent_assistant_config.dart';
import 'conversation_profile_human_agent_handoff_config.dart';
import 'conversation_profile_logging_config.dart';
import 'conversation_profile_new_message_event_notification_config.dart';
import 'conversation_profile_new_recognition_result_notification_config.dart';
import 'conversation_profile_notification_config.dart';
import 'conversation_profile_sip_config.dart';
import 'conversation_profile_stt_config.dart';
import 'conversation_profile_tts_config.dart';

/// Input properties used for looking up and filtering ConversationProfile resources.
class const ConversationProfileState({
  /// Configuration for an automated agent to use with this profile
  /// Structure is documented below.
  final pulumi.Input<ConversationProfileAutomatedAgentConfig?>?
  automatedAgentConfig,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Required. Human readable name for this profile. Max length 1024 bytes.
  final pulumi.Input<String?>? displayName,

  /// Configuration for connecting to a live agent
  /// Structure is documented below.
  final pulumi.Input<ConversationProfileHumanAgentAssistantConfig?>?
  humanAgentAssistantConfig,

  /// Defines the hand off to a live agent, typically on which external agent service provider to connect to a conversation.
  /// Structure is documented below.
  final pulumi.Input<ConversationProfileHumanAgentHandoffConfig?>?
  humanAgentHandoffConfig,

  /// Language code for the conversation profile. This should be a BCP-47 language tag.
  final pulumi.Input<String?>? languageCode,

  /// The location of the conversation profile.
  final pulumi.Input<String?>? location,

  /// Defines logging behavior for conversation lifecycle events.
  /// Structure is documented below.
  final pulumi.Input<ConversationProfileLoggingConfig?>? loggingConfig,

  /// Identifier. The unique identifier of this conversation profile.
  final pulumi.Input<String?>? name,

  /// Pub/Sub topic on which to publish new agent assistant events.
  /// Expects the format "projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/topics/&lt;Topic ID&gt;"
  /// Structure is documented below.
  final pulumi.Input<ConversationProfileNewMessageEventNotificationConfig?>?
  newMessageEventNotificationConfig,

  /// Optional. Configuration for publishing transcription intermediate results. Event will be sent in format of ConversationEvent. If configured, the following information will be populated as ConversationEvent Pub/Sub message attributes: - "participantId" - "participantRole" - "messageId"
  /// Structure is documented below.
  final pulumi.Input<
    ConversationProfileNewRecognitionResultNotificationConfig?
  >?
  newRecognitionResultNotificationConfig,

  /// Pub/Sub topic on which to publish new agent assistant events.
  /// Expects the format "projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/topics/&lt;Topic ID&gt;"
  /// Structure is documented below.
  final pulumi.Input<ConversationProfileNotificationConfig?>?
  notificationConfig,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Name of the CX SecuritySettings reference for the agent.
  final pulumi.Input<String?>? securitySettings,

  /// (Optional, Beta)
  /// Configuration for SIP.
  /// Structure is documented below.
  final pulumi.Input<ConversationProfileSipConfig?>? sipConfig,

  /// Settings for speech transcription.
  /// Structure is documented below.
  final pulumi.Input<ConversationProfileSttConfig?>? sttConfig,

  /// The time zone of this conversational profile.
  final pulumi.Input<String?>? timeZone,

  /// Configuration for Text-to-Speech synthesization. If agent defines synthesization options as well, agent settings overrides the option here.
  /// Structure is documented below.
  final pulumi.Input<ConversationProfileTtsConfig?>? ttsConfig,

  /// (Optional, Beta)
  /// Optional. Whether to use the bidi streaming API in telephony integration for the conversation profile.
  final pulumi.Input<bool?>? useBidiStreaming,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automatedAgentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileAutomatedAgentConfig,
            Map<String, dynamic>
          >(automatedAgentConfig, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'humanAgentAssistantConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileHumanAgentAssistantConfig,
            Map<String, dynamic>
          >(humanAgentAssistantConfig, (value) => value.toMap()),
      'humanAgentHandoffConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileHumanAgentHandoffConfig,
            Map<String, dynamic>
          >(humanAgentHandoffConfig, (value) => value.toMap()),
      'languageCode': ?languageCode,
      'location': ?location,
      'loggingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileLoggingConfig,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
      'name': ?name,
      'newMessageEventNotificationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileNewMessageEventNotificationConfig,
            Map<String, dynamic>
          >(newMessageEventNotificationConfig, (value) => value.toMap()),
      'newRecognitionResultNotificationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileNewRecognitionResultNotificationConfig,
            Map<String, dynamic>
          >(newRecognitionResultNotificationConfig, (value) => value.toMap()),
      'notificationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileNotificationConfig,
            Map<String, dynamic>
          >(notificationConfig, (value) => value.toMap()),
      'project': ?project,
      'securitySettings': ?securitySettings,
      'sipConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileSipConfig,
            Map<String, dynamic>
          >(sipConfig, (value) => value.toMap()),
      'sttConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileSttConfig,
            Map<String, dynamic>
          >(sttConfig, (value) => value.toMap()),
      'timeZone': ?timeZone,
      'ttsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileTtsConfig,
            Map<String, dynamic>
          >(ttsConfig, (value) => value.toMap()),
      'useBidiStreaming': ?useBidiStreaming,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automatedAgentConfig: pulumi.decodeOptionalObjectInput(
        map['automatedAgentConfig'],
        ConversationProfileAutomatedAgentConfig.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      humanAgentAssistantConfig: pulumi.decodeOptionalObjectInput(
        map['humanAgentAssistantConfig'],
        ConversationProfileHumanAgentAssistantConfig.fromMap,
      ),
      humanAgentHandoffConfig: pulumi.decodeOptionalObjectInput(
        map['humanAgentHandoffConfig'],
        ConversationProfileHumanAgentHandoffConfig.fromMap,
      ),
      languageCode: pulumi.decodeOptionalInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      loggingConfig: pulumi.decodeOptionalObjectInput(
        map['loggingConfig'],
        ConversationProfileLoggingConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      newMessageEventNotificationConfig: pulumi.decodeOptionalObjectInput(
        map['newMessageEventNotificationConfig'],
        ConversationProfileNewMessageEventNotificationConfig.fromMap,
      ),
      newRecognitionResultNotificationConfig: pulumi.decodeOptionalObjectInput(
        map['newRecognitionResultNotificationConfig'],
        ConversationProfileNewRecognitionResultNotificationConfig.fromMap,
      ),
      notificationConfig: pulumi.decodeOptionalObjectInput(
        map['notificationConfig'],
        ConversationProfileNotificationConfig.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      securitySettings: pulumi.decodeOptionalInput(
        map['securitySettings'],
        pulumi.decodeString,
      ),
      sipConfig: pulumi.decodeOptionalObjectInput(
        map['sipConfig'],
        ConversationProfileSipConfig.fromMap,
      ),
      sttConfig: pulumi.decodeOptionalObjectInput(
        map['sttConfig'],
        ConversationProfileSttConfig.fromMap,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
      ttsConfig: pulumi.decodeOptionalObjectInput(
        map['ttsConfig'],
        ConversationProfileTtsConfig.fromMap,
      ),
      useBidiStreaming: pulumi.decodeOptionalInput(
        map['useBidiStreaming'],
        pulumi.decodeBool,
      ),
    );
  }
}
