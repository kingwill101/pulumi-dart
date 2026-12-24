// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines logging behavior for conversation lifecycle events.
class const GoogleCloudDialogflowV2beta1LoggingConfigResponse({
  /// Whether to log conversation events like CONVERSATION_STARTED to Stackdriver in the conversation project as JSON format ConversationEvent protos.
  required final pulumi.Input<bool> enableStackdriverLogging,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableStackdriverLogging': enableStackdriverLogging,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableStackdriverLogging: pulumi.decodeInput(
        map['enableStackdriverLogging'],
        pulumi.decodeBool,
      ),
    );
  }
}
