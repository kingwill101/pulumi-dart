// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventGridTopicInputMappingFields({
  /// Specifies the data version of the EventGrid Event to associate with the domain. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? dataVersion,

  /// Specifies the event time of the EventGrid Event to associate with the domain. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? eventTime,

  /// Specifies the event type of the EventGrid Event to associate with the domain. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? eventType,

  /// Specifies the id of the EventGrid Event to associate with the domain. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? id,

  /// Specifies the subject of the EventGrid Event to associate with the domain. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? subject,

  /// Specifies the topic of the EventGrid Event to associate with the domain. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataVersion': ?dataVersion,
      'eventTime': ?eventTime,
      'eventType': ?eventType,
      'id': ?id,
      'subject': ?subject,
      'topic': ?topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataVersion: pulumi.decodeOptionalInput(
        map['dataVersion'],
        pulumi.decodeString,
      ),
      eventTime: pulumi.decodeOptionalInput(
        map['eventTime'],
        pulumi.decodeString,
      ),
      eventType: pulumi.decodeOptionalInput(
        map['eventType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      subject: pulumi.decodeOptionalInput(map['subject'], pulumi.decodeString),
      topic: pulumi.decodeOptionalInput(map['topic'], pulumi.decodeString),
    );
  }
}
