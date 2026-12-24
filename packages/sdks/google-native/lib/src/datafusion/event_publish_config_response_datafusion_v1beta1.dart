// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Confirguration of PubSubEventWriter.
class const EventPublishConfigResponseDatafusionV1beta1({
  /// Option to enable Event Publishing.
  required final pulumi.Input<bool> enabled,

  /// The resource name of the Pub/Sub topic. Format: projects/{project_id}/topics/{topic_id}
  required final pulumi.Input<String> topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'topic': topic};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      topic: pulumi.decodeInput(map['topic'], pulumi.decodeString),
    );
  }
}
