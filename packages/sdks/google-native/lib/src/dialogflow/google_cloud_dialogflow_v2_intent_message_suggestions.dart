// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_intent_message_suggestion.dart';

/// The collection of suggestions.
class const GoogleCloudDialogflowV2IntentMessageSuggestions({
  /// The list of suggested replies.
  required final pulumi.Input<
    List<GoogleCloudDialogflowV2IntentMessageSuggestion>
  >
  suggestions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'suggestions':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowV2IntentMessageSuggestion>,
            List<Map<String, dynamic>>
          >(
            suggestions,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2IntentMessageSuggestion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      suggestions: pulumi.decodeInput(
        map['suggestions'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2IntentMessageSuggestion.fromMap,
        ),
      ),
    );
  }
}
