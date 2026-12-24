// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_state_response.dart';
import 'event_response.dart';

/// The instance view of the init container. Only valid in response.
class const InitContainerPropertiesDefinitionResponseInstanceView({
  /// The current state of the init container.
  required final pulumi.Input<ContainerStateResponse> currentState,

  /// The events of the init container.
  required final pulumi.Input<List<EventResponse>> events,

  /// The previous state of the init container.
  required final pulumi.Input<ContainerStateResponse> previousState,

  /// The number of times that the init container has been restarted.
  required final pulumi.Input<int> restartCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentState':
          pulumi.Input.mapInputValue<
            ContainerStateResponse,
            Map<String, dynamic>
          >(currentState, (value) => value.toMap()),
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
      'previousState':
          pulumi.Input.mapInputValue<
            ContainerStateResponse,
            Map<String, dynamic>
          >(previousState, (value) => value.toMap()),
      'restartCount': restartCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentState: pulumi.decodeObjectInput(
        map['currentState'],
        ContainerStateResponse.fromMap,
      ),
      events: pulumi.decodeInput(
        map['events'],
        (value) => pulumi.decodeObjectList(value, EventResponse.fromMap),
      ),
      previousState: pulumi.decodeObjectInput(
        map['previousState'],
        ContainerStateResponse.fromMap,
      ),
      restartCount: pulumi.decodeInput(map['restartCount'], pulumi.decodeInt),
    );
  }
}
