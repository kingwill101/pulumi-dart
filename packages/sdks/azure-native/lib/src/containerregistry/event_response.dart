// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_request_message_response.dart';
import 'event_response_message_response.dart';

/// The event for a webhook.
class const EventResponse({
  /// The event request message sent to the service URI.
  final pulumi.Input<EventRequestMessageResponse?>? eventRequestMessage,

  /// The event response message received from the service URI.
  final pulumi.Input<EventResponseMessageResponse?>? eventResponseMessage,

  /// The event ID.
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventRequestMessage':
          ?pulumi.Input.mapOptionalInputValue<
            EventRequestMessageResponse,
            Map<String, dynamic>
          >(eventRequestMessage, (value) => value.toMap()),
      'eventResponseMessage':
          ?pulumi.Input.mapOptionalInputValue<
            EventResponseMessageResponse,
            Map<String, dynamic>
          >(eventResponseMessage, (value) => value.toMap()),
      'id': ?id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventRequestMessage: pulumi.decodeOptionalObjectInput(
        map['eventRequestMessage'],
        EventRequestMessageResponse.fromMap,
      ),
      eventResponseMessage: pulumi.decodeOptionalObjectInput(
        map['eventResponseMessage'],
        EventResponseMessageResponse.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
    );
  }
}
