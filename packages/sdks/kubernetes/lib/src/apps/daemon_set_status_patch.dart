// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'daemon_set_condition_patch.dart';

/// DaemonSetStatus represents the current status of a daemon set.
class const DaemonSetStatusPatch({
  /// Count of hash collisions for the DaemonSet. The DaemonSet controller uses this field as a collision avoidance mechanism when it needs to create the name for the newest ControllerRevision.
  final pulumi.Input<int?>? collisionCount,

  /// Represents the latest available observations of a DaemonSet's current state.
  final pulumi.Input<List<DaemonSetConditionPatch>?>? conditions,

  /// The number of nodes that are running at least 1 daemon pod and are supposed to run the daemon pod. More info: https://kubernetes.io/docs/concepts/workloads/controllers/daemonset/
  final pulumi.Input<int?>? currentNumberScheduled,

  /// The total number of nodes that should be running the daemon pod (including nodes correctly running the daemon pod). More info: https://kubernetes.io/docs/concepts/workloads/controllers/daemonset/
  final pulumi.Input<int?>? desiredNumberScheduled,

  /// The number of nodes that should be running the daemon pod and have one or more of the daemon pod running and available (ready for at least spec.minReadySeconds)
  final pulumi.Input<int?>? numberAvailable,

  /// The number of nodes that are running the daemon pod, but are not supposed to run the daemon pod. More info: https://kubernetes.io/docs/concepts/workloads/controllers/daemonset/
  final pulumi.Input<int?>? numberMisscheduled,

  /// numberReady is the number of nodes that should be running the daemon pod and have one or more of the daemon pod running with a Ready Condition.
  final pulumi.Input<int?>? numberReady,

  /// The number of nodes that should be running the daemon pod and have none of the daemon pod running and available (ready for at least spec.minReadySeconds)
  final pulumi.Input<int?>? numberUnavailable,

  /// The most recent generation observed by the daemon set controller.
  final pulumi.Input<int?>? observedGeneration,

  /// The total number of nodes that are running updated daemon pod
  final pulumi.Input<int?>? updatedNumberScheduled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collisionCount': ?collisionCount,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<DaemonSetConditionPatch>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  DaemonSetConditionPatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'currentNumberScheduled': ?currentNumberScheduled,
      'desiredNumberScheduled': ?desiredNumberScheduled,
      'numberAvailable': ?numberAvailable,
      'numberMisscheduled': ?numberMisscheduled,
      'numberReady': ?numberReady,
      'numberUnavailable': ?numberUnavailable,
      'observedGeneration': ?observedGeneration,
      'updatedNumberScheduled': ?updatedNumberScheduled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collisionCount: pulumi.decodeOptionalInput(
        map['collisionCount'],
        pulumi.decodeInt,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) =>
            pulumi.decodeObjectList(value, DaemonSetConditionPatch.fromMap),
      ),
      currentNumberScheduled: pulumi.decodeOptionalInput(
        map['currentNumberScheduled'],
        pulumi.decodeInt,
      ),
      desiredNumberScheduled: pulumi.decodeOptionalInput(
        map['desiredNumberScheduled'],
        pulumi.decodeInt,
      ),
      numberAvailable: pulumi.decodeOptionalInput(
        map['numberAvailable'],
        pulumi.decodeInt,
      ),
      numberMisscheduled: pulumi.decodeOptionalInput(
        map['numberMisscheduled'],
        pulumi.decodeInt,
      ),
      numberReady: pulumi.decodeOptionalInput(
        map['numberReady'],
        pulumi.decodeInt,
      ),
      numberUnavailable: pulumi.decodeOptionalInput(
        map['numberUnavailable'],
        pulumi.decodeInt,
      ),
      observedGeneration: pulumi.decodeOptionalInput(
        map['observedGeneration'],
        pulumi.decodeInt,
      ),
      updatedNumberScheduled: pulumi.decodeOptionalInput(
        map['updatedNumberScheduled'],
        pulumi.decodeInt,
      ),
    );
  }
}
