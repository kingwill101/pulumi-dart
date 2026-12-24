// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// JMS message denotes the source of the event
class const JMSResponse({
  /// Optional. Name of the JMS source. i.e. queueName or topicName
  required final pulumi.Input<String> name,

  /// Optional. Type of the JMS Source. i.e. Queue or Topic
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
