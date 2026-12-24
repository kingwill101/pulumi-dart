// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreHarnessTruncationConfigSlidingWindow({
  /// Number of recent messages to keep in the conversation window.
  required final pulumi.Input<int> messagesCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'messagesCount': messagesCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messagesCount: pulumi.decodeInput(map['messagesCount'], pulumi.decodeInt),
    );
  }
}
