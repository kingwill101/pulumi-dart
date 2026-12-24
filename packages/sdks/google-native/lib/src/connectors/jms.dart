// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'jmstype.dart';

/// JMS message denotes the source of the event
class const JMS({
  /// Optional. Name of the JMS source. i.e. queueName or topicName
  final pulumi.Input<String?>? name,

  /// Optional. Type of the JMS Source. i.e. Queue or Topic
  final pulumi.Input<JMSType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'type': ?pulumi.Input.mapOptionalInputValue<JMSType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeEnumOptionalInput(map['type'], JMSType.fromValue),
    );
  }
}
