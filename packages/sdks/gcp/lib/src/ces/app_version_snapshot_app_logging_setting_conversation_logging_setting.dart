// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotAppLoggingSettingConversationLoggingSetting({
  /// (Output)
  /// Whether to disable conversation logging for the sessions.
  final pulumi.Input<bool?>? disableConversationLogging,

  /// (Output)
  /// Controls the retention window for the conversation.
  /// If not set, the conversation will be retained for 365 days.
  final pulumi.Input<String?>? retentionWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableConversationLogging': ?disableConversationLogging,
      'retentionWindow': ?retentionWindow,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableConversationLogging: pulumi.decodeOptionalInput(
        map['disableConversationLogging'],
        pulumi.decodeBool,
      ),
      retentionWindow: pulumi.decodeOptionalInput(
        map['retentionWindow'],
        pulumi.decodeString,
      ),
    );
  }
}
