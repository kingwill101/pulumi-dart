// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_event_response.dart';
import 'container_state_response.dart';

/// Runtime information of a container instance.
class const ContainerInstanceViewResponse({
  /// Current container instance state.
  final pulumi.Input<ContainerStateResponse?>? currentState,

  /// The events of this container instance.
  final pulumi.Input<List<ContainerEventResponse>?>? events,

  /// Previous container instance state.
  final pulumi.Input<ContainerStateResponse?>? previousState,

  /// The number of times the container has been restarted.
  final pulumi.Input<int?>? restartCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentState':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerStateResponse,
            Map<String, dynamic>
          >(currentState, (value) => value.toMap()),
      'events':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContainerEventResponse>,
            List<Map<String, dynamic>>
          >(
            events,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerEventResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'previousState':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerStateResponse,
            Map<String, dynamic>
          >(previousState, (value) => value.toMap()),
      'restartCount': ?restartCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentState: pulumi.decodeOptionalObjectInput(
        map['currentState'],
        ContainerStateResponse.fromMap,
      ),
      events: pulumi.decodeOptionalInput(
        map['events'],
        (value) =>
            pulumi.decodeObjectList(value, ContainerEventResponse.fromMap),
      ),
      previousState: pulumi.decodeOptionalObjectInput(
        map['previousState'],
        ContainerStateResponse.fromMap,
      ),
      restartCount: pulumi.decodeOptionalInput(
        map['restartCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
