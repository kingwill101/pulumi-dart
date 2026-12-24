// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConversationProfileHumanAgentAssistantConfigNotificationConfig({
  /// Format of the message
  /// Possible values are: `MESSAGE_FORMAT_UNSPECIFIED`, `PROTO`, `JSON`.
  final pulumi.Input<String?>? messageFormat,

  /// Name of the Pub/Sub topic to publish conversation events
  final pulumi.Input<String?>? topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'messageFormat': ?messageFormat, 'topic': ?topic};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messageFormat: pulumi.decodeOptionalInput(
        map['messageFormat'],
        pulumi.decodeString,
      ),
      topic: pulumi.decodeOptionalInput(map['topic'], pulumi.decodeString),
    );
  }
}
