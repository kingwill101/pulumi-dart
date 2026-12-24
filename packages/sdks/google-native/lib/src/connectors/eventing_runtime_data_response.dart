// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'eventing_status_response.dart';

/// Eventing runtime data has the details related to eventing managed by the system.
class const EventingRuntimeDataResponse({
  /// Events listener endpoint. The value will populated after provisioning the events listener.
  required final pulumi.Input<String> eventsListenerEndpoint,

  /// Events listener PSC Service attachment. The value will be populated after provisioning the events listener with private connectivity enabled.
  required final pulumi.Input<String> eventsListenerPscSa,

  /// Current status of eventing.
  required final pulumi.Input<EventingStatusResponse> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventsListenerEndpoint': eventsListenerEndpoint,
      'eventsListenerPscSa': eventsListenerPscSa,
      'status':
          pulumi.Input.mapInputValue<
            EventingStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventsListenerEndpoint: pulumi.decodeInput(
        map['eventsListenerEndpoint'],
        pulumi.decodeString,
      ),
      eventsListenerPscSa: pulumi.decodeInput(
        map['eventsListenerPscSa'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeObjectInput(
        map['status'],
        EventingStatusResponse.fromMap,
      ),
    );
  }
}
