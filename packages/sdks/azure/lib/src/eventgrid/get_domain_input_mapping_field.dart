// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDomainInputMappingField({
  /// Specifies the default data version of the EventGrid Event associated with the domain.
  required final pulumi.Input<String> dataVersion,

  /// Specifies the event time of the EventGrid Event associated with the domain.
  required final pulumi.Input<String> eventTime,

  /// Specifies the default event type of the EventGrid Event associated with the domain.
  required final pulumi.Input<String> eventType,

  /// Specifies the id of the EventGrid Event associated with the domain.
  required final pulumi.Input<String> id,

  /// Specifies the default subject of the EventGrid Event associated with the domain.
  required final pulumi.Input<String> subject,

  /// Specifies the topic of the EventGrid Event associated with the domain.
  required final pulumi.Input<String> topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataVersion': dataVersion,
      'eventTime': eventTime,
      'eventType': eventType,
      'id': id,
      'subject': subject,
      'topic': topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataVersion: pulumi.decodeInput(map['dataVersion'], pulumi.decodeString),
      eventTime: pulumi.decodeInput(map['eventTime'], pulumi.decodeString),
      eventType: pulumi.decodeInput(map['eventType'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
      topic: pulumi.decodeInput(map['topic'], pulumi.decodeString),
    );
  }
}
