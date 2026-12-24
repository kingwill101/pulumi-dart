// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_state_running.dart';
import 'container_state_terminated.dart';
import 'container_state_waiting.dart';

/// ContainerState holds a possible state of container. Only one of its members may be specified. If none of them is specified, the default one is ContainerStateWaiting.
class const ContainerState({
  /// Details about a running container
  final pulumi.Input<ContainerStateRunning?>? running,

  /// Details about a terminated container
  final pulumi.Input<ContainerStateTerminated?>? terminated,

  /// Details about a waiting container
  final pulumi.Input<ContainerStateWaiting?>? waiting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'running':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerStateRunning,
            Map<String, dynamic>
          >(running, (value) => value.toMap()),
      'terminated':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerStateTerminated,
            Map<String, dynamic>
          >(terminated, (value) => value.toMap()),
      'waiting':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerStateWaiting,
            Map<String, dynamic>
          >(waiting, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      running: pulumi.decodeOptionalObjectInput(
        map['running'],
        ContainerStateRunning.fromMap,
      ),
      terminated: pulumi.decodeOptionalObjectInput(
        map['terminated'],
        ContainerStateTerminated.fromMap,
      ),
      waiting: pulumi.decodeOptionalObjectInput(
        map['waiting'],
        ContainerStateWaiting.fromMap,
      ),
    );
  }
}
