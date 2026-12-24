// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_response.dart';

/// The instance view of the container group. Only valid in response.
class const ContainerGroupPropertiesResponseInstanceView({
  /// The events of this container group.
  required final pulumi.Input<List<EventResponse>> events,

  /// The state of the container group. Only valid in response.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'events':
          pulumi.Input.mapInputValue<
            List<EventResponse>,
            List<Map<String, dynamic>>
          >(
            events,
            (value) =>
                pulumi.Input.encodeList<EventResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      events: pulumi.decodeInput(
        map['events'],
        (value) => pulumi.decodeObjectList(value, EventResponse.fromMap),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
