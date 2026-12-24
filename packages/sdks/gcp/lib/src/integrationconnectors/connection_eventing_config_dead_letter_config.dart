// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionEventingConfigDeadLetterConfig({
  /// Project which has the topic given.
  required final pulumi.Input<String> projectId,

  /// Topic to push events which couldn't be processed.
  required final pulumi.Input<String> topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'projectId': projectId, 'topic': topic};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
      topic: pulumi.decodeInput(map['topic'], pulumi.decodeString),
    );
  }
}
