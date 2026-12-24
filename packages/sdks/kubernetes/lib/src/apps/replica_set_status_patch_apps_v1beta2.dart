// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replica_set_condition_patch_apps_v1beta2.dart';

/// ReplicaSetStatus represents the current status of a ReplicaSet.
class const ReplicaSetStatusPatchAppsV1beta2({
  /// The number of available replicas (ready for at least minReadySeconds) for this replica set.
  final pulumi.Input<int?>? availableReplicas,

  /// Represents the latest available observations of a replica set's current state.
  final pulumi.Input<List<ReplicaSetConditionPatchAppsV1beta2>?>? conditions,

  /// The number of pods that have labels matching the labels of the pod template of the replicaset.
  final pulumi.Input<int?>? fullyLabeledReplicas,

  /// ObservedGeneration reflects the generation of the most recently observed ReplicaSet.
  final pulumi.Input<int?>? observedGeneration,

  /// The number of ready replicas for this replica set.
  final pulumi.Input<int?>? readyReplicas,

  /// Replicas is the most recently oberved number of replicas. More info: https://kubernetes.io/docs/concepts/workloads/controllers/replicationcontroller/#what-is-a-replicationcontroller
  final pulumi.Input<int?>? replicas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableReplicas': ?availableReplicas,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReplicaSetConditionPatchAppsV1beta2>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  ReplicaSetConditionPatchAppsV1beta2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fullyLabeledReplicas': ?fullyLabeledReplicas,
      'observedGeneration': ?observedGeneration,
      'readyReplicas': ?readyReplicas,
      'replicas': ?replicas,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableReplicas: pulumi.decodeOptionalInput(
        map['availableReplicas'],
        pulumi.decodeInt,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          ReplicaSetConditionPatchAppsV1beta2.fromMap,
        ),
      ),
      fullyLabeledReplicas: pulumi.decodeOptionalInput(
        map['fullyLabeledReplicas'],
        pulumi.decodeInt,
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
    );
  }
}
