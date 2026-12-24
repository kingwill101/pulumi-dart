// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a single followup intent in the chain.
class const GoogleCloudDialogflowV2beta1IntentFollowupIntentInfoResponse({
  /// The unique identifier of the followup intent. Format: `projects//agent/intents/`.
  required final pulumi.Input<String> followupIntentName,

  /// The unique identifier of the followup intent's parent. Format: `projects//agent/intents/`.
  required final pulumi.Input<String> parentFollowupIntentName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'followupIntentName': followupIntentName,
      'parentFollowupIntentName': parentFollowupIntentName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      followupIntentName: pulumi.decodeInput(
        map['followupIntentName'],
        pulumi.decodeString,
      ),
      parentFollowupIntentName: pulumi.decodeInput(
        map['parentFollowupIntentName'],
        pulumi.decodeString,
      ),
    );
  }
}
