// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_controller_condition.dart';

/// ReplicationControllerStatus represents the current status of a replication controller.
class const ReplicationControllerStatus({
  /// The number of available replicas (ready for at least minReadySeconds) for this replication controller.
  final pulumi.Input<int?>? availableReplicas,

  /// Represents the latest available observations of a replication controller's current state.
  final pulumi.Input<List<ReplicationControllerCondition>?>? conditions,

  /// The number of pods that have labels matching the labels of the pod template of the replication controller.
  final pulumi.Input<int?>? fullyLabeledReplicas,

  /// ObservedGeneration reflects the generation of the most recently observed replication controller.
  final pulumi.Input<int?>? observedGeneration,

  /// The number of ready replicas for this replication controller.
  final pulumi.Input<int?>? readyReplicas,

  /// Replicas is the most recently observed number of replicas. More info: https://kubernetes.io/docs/concepts/workloads/controllers/replicationcontroller#what-is-a-replicationcontroller
  required final pulumi.Input<int> replicas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableReplicas': ?availableReplicas,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReplicationControllerCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  ReplicationControllerCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fullyLabeledReplicas': ?fullyLabeledReplicas,
      'observedGeneration': ?observedGeneration,
      'readyReplicas': ?readyReplicas,
      'replicas': replicas,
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
          ReplicationControllerCondition.fromMap,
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
      replicas: pulumi.decodeInput(map['replicas'], pulumi.decodeInt),
    );
  }
}
