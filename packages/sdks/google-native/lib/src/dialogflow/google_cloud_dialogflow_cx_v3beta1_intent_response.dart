// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_intent_parameter_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_intent_training_phrase_response.dart';

/// An intent represents a user's intent to interact with a conversational agent. You can provide information for the Dialogflow API to use to match user input to an intent by adding training phrases (i.e., examples of user input) to your intent.
class const GoogleCloudDialogflowCxV3beta1IntentResponse({
  /// Human readable description for better understanding an intent like its scope, content, result etc. Maximum character limit: 140 characters.
  required final pulumi.Input<String> description,

  /// The human-readable name of the intent, unique within the agent.
  required final pulumi.Input<String> displayName,

  /// Indicates whether this is a fallback intent. Currently only default fallback intent is allowed in the agent, which is added upon agent creation. Adding training phrases to fallback intent is useful in the case of requests that are mistakenly matched, since training phrases assigned to fallback intents act as negative examples that triggers no-match event.
  required final pulumi.Input<bool> isFallback,

  /// The key/value metadata to label an intent. Labels can contain lowercase letters, digits and the symbols '-' and '_'. International characters are allowed, including letters from unicase alphabets. Keys must start with a letter. Keys and values can be no longer than 63 characters and no more than 128 bytes. Prefix "sys-" is reserved for Dialogflow defined labels. Currently allowed Dialogflow defined labels include: * sys-head * sys-contextual The above labels do not require value. "sys-head" means the intent is a head intent. "sys-contextual" means the intent is a contextual intent.
  required final pulumi.Input<Map<String, String>> labels,

  /// The unique identifier of the intent. Required for the Intents.UpdateIntent method. Intents.CreateIntent populates the name automatically. Format: `projects//locations//agents//intents/`.
  required final pulumi.Input<String> name,

  /// The collection of parameters associated with the intent.
  required final pulumi.Input<
    List<GoogleCloudDialogflowCxV3beta1IntentParameterResponse>
  >
  parameters,

  /// The priority of this intent. Higher numbers represent higher priorities. - If the supplied value is unspecified or 0, the service translates the value to 500,000, which corresponds to the `Normal` priority in the console. - If the supplied value is negative, the intent is ignored in runtime detect intent requests.
  required final pulumi.Input<int> priority,

  /// The collection of training phrases the agent is trained on to identify the intent.
  required final pulumi.Input<
    List<GoogleCloudDialogflowCxV3beta1IntentTrainingPhraseResponse>
  >
  trainingPhrases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'displayName': displayName,
      'isFallback': isFallback,
      'labels': labels,
      'name': name,
      'parameters':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowCxV3beta1IntentParameterResponse>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3beta1IntentParameterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'priority': priority,
      'trainingPhrases':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowCxV3beta1IntentTrainingPhraseResponse>,
            List<Map<String, dynamic>>
          >(
            trainingPhrases,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3beta1IntentTrainingPhraseResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      isFallback: pulumi.decodeInput(map['isFallback'], pulumi.decodeBool),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1IntentParameterResponse.fromMap,
        ),
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      trainingPhrases: pulumi.decodeInput(
        map['trainingPhrases'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1IntentTrainingPhraseResponse.fromMap,
        ),
      ),
    );
  }
}
