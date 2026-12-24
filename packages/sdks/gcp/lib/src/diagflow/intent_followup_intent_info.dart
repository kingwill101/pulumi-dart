// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IntentFollowupIntentInfo({
  /// The unique identifier of the followup intent.
  /// Format: projects/&lt;Project ID&gt;/agent/intents/&lt;Intent ID&gt;.
  final pulumi.Input<String?>? followupIntentName,

  /// The unique identifier of the parent intent in the chain of followup intents.
  /// Format: projects/&lt;Project ID&gt;/agent/intents/&lt;Intent ID&gt;.
  final pulumi.Input<String?>? parentFollowupIntentName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'followupIntentName': ?followupIntentName,
      'parentFollowupIntentName': ?parentFollowupIntentName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      followupIntentName: pulumi.decodeOptionalInput(
        map['followupIntentName'],
        pulumi.decodeString,
      ),
      parentFollowupIntentName: pulumi.decodeOptionalInput(
        map['parentFollowupIntentName'],
        pulumi.decodeString,
      ),
    );
  }
}
