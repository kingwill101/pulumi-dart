// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the intent to trigger programmatically rather than as a result of natural language processing.
class const GoogleCloudDialogflowCxV3beta1IntentInputResponse({
  /// The unique identifier of the intent. Format: `projects//locations//agents//intents/`.
  required final pulumi.Input<String> intent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'intent': intent};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(intent: pulumi.decodeInput(map['intent'], pulumi.decodeString));
  }
}
