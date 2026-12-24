// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_context_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_followup_intent_info_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_parameter_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_training_phrase_response.dart';

/// Result data returned by getIntent.
class const GetIntentDialogflowV2beta1Result({
  /// Optional. The name of the action associated with the intent. Note: The action name must not contain whitespaces.
  final String? action,

  /// Optional. The list of platforms for which the first responses will be copied from the messages in PLATFORM_UNSPECIFIED (i.e. default platform).
  final List<String>? defaultResponsePlatforms,

  /// The name of this intent.
  final String? displayName,

  /// Optional. Indicates that this intent ends an interaction. Some integrations (e.g., Actions on Google or Dialogflow phone gateway) use this information to close interaction with an end user. Default is false.
  final bool? endInteraction,

  /// Optional. The collection of event names that trigger the intent. If the collection of input contexts is not empty, all of the contexts must be present in the active user session for an event to trigger this intent. Event names are limited to 150 characters.
  final List<String>? events,

  /// Information about all followup intents that have this intent as a direct or indirect parent. We populate this field only in the output.
  final List<GoogleCloudDialogflowV2beta1IntentFollowupIntentInfoResponse>?
  followupIntentInfo,

  /// Optional. The list of context names required for this intent to be triggered. Formats: - `projects//agent/sessions/-/contexts/` - `projects//locations//agent/sessions/-/contexts/`
  final List<String>? inputContextNames,

  /// Optional. Indicates whether this is a fallback intent.
  final bool? isFallback,

  /// Optional. Indicates that a live agent should be brought in to handle the interaction with the user. In most cases, when you set this flag to true, you would also want to set end_interaction to true as well. Default is false.
  final bool? liveAgentHandoff,

  /// Optional. The collection of rich messages corresponding to the `Response` field in the Dialogflow console.
  final List<GoogleCloudDialogflowV2beta1IntentMessageResponse>? messages,

  /// Optional. Indicates whether Machine Learning is disabled for the intent. Note: If `ml_disabled` setting is set to true, then this intent is not taken into account during inference in `ML ONLY` match mode. Also, auto-markup in the UI is turned off.
  final bool? mlDisabled,

  /// Optional. Indicates whether Machine Learning is enabled for the intent. Note: If `ml_enabled` setting is set to false, then this intent is not taken into account during inference in `ML ONLY` match mode. Also, auto-markup in the UI is turned off. DEPRECATED! Please use `ml_disabled` field instead. NOTE: If both `ml_enabled` and `ml_disabled` are either not set or false, then the default value is determined as follows: - Before April 15th, 2018 the default is: ml_enabled = false / ml_disabled = true. - After April 15th, 2018 the default is: ml_enabled = true / ml_disabled = false.
  final bool? mlEnabled,

  /// Optional. The unique identifier of this intent. Required for Intents.UpdateIntent and Intents.BatchUpdateIntents methods. Supported formats: - `projects//agent/intents/` - `projects//locations//agent/intents/`
  final String? name,

  /// Optional. The collection of contexts that are activated when the intent is matched. Context messages in this collection should not set the parameters field. Setting the `lifespan_count` to 0 will reset the context when the intent is matched. Format: `projects//agent/sessions/-/contexts/`.
  final List<GoogleCloudDialogflowV2beta1ContextResponse>? outputContexts,

  /// Optional. The collection of parameters associated with the intent.
  final List<GoogleCloudDialogflowV2beta1IntentParameterResponse>? parameters,

  /// Optional. The unique identifier of the parent intent in the chain of followup intents. You can set this field when creating an intent, for example with CreateIntent or BatchUpdateIntents, in order to make this intent a followup intent. It identifies the parent followup intent. Format: `projects//agent/intents/`.
  final String? parentFollowupIntentName,

  /// Optional. The priority of this intent. Higher numbers represent higher priorities. - If the supplied value is unspecified or 0, the service translates the value to 500,000, which corresponds to the `Normal` priority in the console. - If the supplied value is negative, the intent is ignored in runtime detect intent requests.
  final int? priority,

  /// Optional. Indicates whether to delete all contexts in the current session when this intent is matched.
  final bool? resetContexts,

  /// The unique identifier of the root intent in the chain of followup intents. It identifies the correct followup intents chain for this intent. Format: `projects//agent/intents/`.
  final String? rootFollowupIntentName,

  /// Optional. The collection of examples that the agent is trained on.
  final List<GoogleCloudDialogflowV2beta1IntentTrainingPhraseResponse>?
  trainingPhrases,

  /// Optional. Indicates whether webhooks are enabled for the intent.
  final String? webhookState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'defaultResponsePlatforms': ?defaultResponsePlatforms,
      'displayName': ?displayName,
      'endInteraction': ?endInteraction,
      'events': ?events,
      'followupIntentInfo': ?switch (followupIntentInfo) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDialogflowV2beta1IntentFollowupIntentInfoResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'inputContextNames': ?inputContextNames,
      'isFallback': ?isFallback,
      'liveAgentHandoff': ?liveAgentHandoff,
      'messages': ?switch (messages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDialogflowV2beta1IntentMessageResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'mlDisabled': ?mlDisabled,
      'mlEnabled': ?mlEnabled,
      'name': ?name,
      'outputContexts': ?switch (outputContexts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDialogflowV2beta1ContextResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'parameters': ?switch (parameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDialogflowV2beta1IntentParameterResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'parentFollowupIntentName': ?parentFollowupIntentName,
      'priority': ?priority,
      'resetContexts': ?resetContexts,
      'rootFollowupIntentName': ?rootFollowupIntentName,
      'trainingPhrases': ?switch (trainingPhrases) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDialogflowV2beta1IntentTrainingPhraseResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'webhookState': ?webhookState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptional(map['action'], pulumi.decodeString),
      defaultResponsePlatforms: pulumi.decodeOptional(
        map['defaultResponsePlatforms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      endInteraction: pulumi.decodeOptional(
        map['endInteraction'],
        pulumi.decodeBool,
      ),
      events: pulumi.decodeOptional(
        map['events'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      followupIntentInfo: pulumi.decodeOptional(
        map['followupIntentInfo'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1IntentFollowupIntentInfoResponse.fromMap,
        ),
      ),
      inputContextNames: pulumi.decodeOptional(
        map['inputContextNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isFallback: pulumi.decodeOptional(map['isFallback'], pulumi.decodeBool),
      liveAgentHandoff: pulumi.decodeOptional(
        map['liveAgentHandoff'],
        pulumi.decodeBool,
      ),
      messages: pulumi.decodeOptional(
        map['messages'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1IntentMessageResponse.fromMap,
        ),
      ),
      mlDisabled: pulumi.decodeOptional(map['mlDisabled'], pulumi.decodeBool),
      mlEnabled: pulumi.decodeOptional(map['mlEnabled'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outputContexts: pulumi.decodeOptional(
        map['outputContexts'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1ContextResponse.fromMap,
        ),
      ),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1IntentParameterResponse.fromMap,
        ),
      ),
      parentFollowupIntentName: pulumi.decodeOptional(
        map['parentFollowupIntentName'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      resetContexts: pulumi.decodeOptional(
        map['resetContexts'],
        pulumi.decodeBool,
      ),
      rootFollowupIntentName: pulumi.decodeOptional(
        map['rootFollowupIntentName'],
        pulumi.decodeString,
      ),
      trainingPhrases: pulumi.decodeOptional(
        map['trainingPhrases'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1IntentTrainingPhraseResponse.fromMap,
        ),
      ),
      webhookState: pulumi.decodeOptional(
        map['webhookState'],
        pulumi.decodeString,
      ),
    );
  }
}
