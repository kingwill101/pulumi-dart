// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_state_running_patch.dart';
import 'container_state_terminated_patch.dart';
import 'container_state_waiting_patch.dart';

/// ContainerState holds a possible state of container. Only one of its members may be specified. If none of them is specified, the default one is ContainerStateWaiting.
class const ContainerStatePatch({
  /// Details about a running container
  final pulumi.Input<ContainerStateRunningPatch?>? running,

  /// Details about a terminated container
  final pulumi.Input<ContainerStateTerminatedPatch?>? terminated,

  /// Details about a waiting container
  final pulumi.Input<ContainerStateWaitingPatch?>? waiting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'running':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerStateRunningPatch,
            Map<String, dynamic>
          >(running, (value) => value.toMap()),
      'terminated':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerStateTerminatedPatch,
            Map<String, dynamic>
          >(terminated, (value) => value.toMap()),
      'waiting':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerStateWaitingPatch,
            Map<String, dynamic>
          >(waiting, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      running: pulumi.decodeOptionalObjectInput(
        map['running'],
        ContainerStateRunningPatch.fromMap,
      ),
      terminated: pulumi.decodeOptionalObjectInput(
        map['terminated'],
        ContainerStateTerminatedPatch.fromMap,
      ),
      waiting: pulumi.decodeOptionalObjectInput(
        map['waiting'],
        ContainerStateWaitingPatch.fromMap,
      ),
    );
  }
}
