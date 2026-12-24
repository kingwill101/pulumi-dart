// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stateful_set_condition_patch.dart';

/// StatefulSetStatus represents the current state of a StatefulSet.
class const StatefulSetStatusPatch({
  /// Total number of available pods (ready for at least minReadySeconds) targeted by this statefulset.
  final pulumi.Input<int?>? availableReplicas,

  /// collisionCount is the count of hash collisions for the StatefulSet. The StatefulSet controller uses this field as a collision avoidance mechanism when it needs to create the name for the newest ControllerRevision.
  final pulumi.Input<int?>? collisionCount,

  /// Represents the latest available observations of a statefulset's current state.
  final pulumi.Input<List<StatefulSetConditionPatch>?>? conditions,

  /// currentReplicas is the number of Pods created by the StatefulSet controller from the StatefulSet version indicated by currentRevision.
  final pulumi.Input<int?>? currentReplicas,

  /// currentRevision, if not empty, indicates the version of the StatefulSet used to generate Pods in the sequence [0,currentReplicas).
  final pulumi.Input<String?>? currentRevision,

  /// observedGeneration is the most recent generation observed for this StatefulSet. It corresponds to the StatefulSet's generation, which is updated on mutation by the API Server.
  final pulumi.Input<int?>? observedGeneration,

  /// readyReplicas is the number of pods created for this StatefulSet with a Ready Condition.
  final pulumi.Input<int?>? readyReplicas,

  /// replicas is the number of Pods created by the StatefulSet controller.
  final pulumi.Input<int?>? replicas,

  /// updateRevision, if not empty, indicates the version of the StatefulSet used to generate Pods in the sequence [replicas-updatedReplicas,replicas)
  final pulumi.Input<String?>? updateRevision,

  /// updatedReplicas is the number of Pods created by the StatefulSet controller from the StatefulSet version indicated by updateRevision.
  final pulumi.Input<int?>? updatedReplicas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableReplicas': ?availableReplicas,
      'collisionCount': ?collisionCount,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<StatefulSetConditionPatch>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  StatefulSetConditionPatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'currentReplicas': ?currentReplicas,
      'currentRevision': ?currentRevision,
      'observedGeneration': ?observedGeneration,
      'readyReplicas': ?readyReplicas,
      'replicas': ?replicas,
      'updateRevision': ?updateRevision,
      'updatedReplicas': ?updatedReplicas,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableReplicas: pulumi.decodeOptionalInput(
        map['availableReplicas'],
        pulumi.decodeInt,
      ),
      collisionCount: pulumi.decodeOptionalInput(
        map['collisionCount'],
        pulumi.decodeInt,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) =>
            pulumi.decodeObjectList(value, StatefulSetConditionPatch.fromMap),
      ),
      currentReplicas: pulumi.decodeOptionalInput(
        map['currentReplicas'],
        pulumi.decodeInt,
      ),
      currentRevision: pulumi.decodeOptionalInput(
        map['currentRevision'],
        pulumi.decodeString,
      ),
      observedGeneration: pulumi.decodeOptionalInput(
        map['observedGeneration'],
        pulumi.decodeInt,
      ),
      readyReplicas: pulumi.decodeOptionalInput(
        map['readyReplicas'],
        pulumi.decodeInt,
      ),
      replicas: pulumi.decodeOptionalInput(map['replicas'], pulumi.decodeInt),
      updateRevision: pulumi.decodeOptionalInput(
        map['updateRevision'],
        pulumi.decodeString,
      ),
      updatedReplicas: pulumi.decodeOptionalInput(
        map['updatedReplicas'],
        pulumi.decodeInt,
      ),
    );
  }
}
