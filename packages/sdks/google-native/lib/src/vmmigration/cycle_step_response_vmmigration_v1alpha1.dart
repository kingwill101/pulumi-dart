// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replicating_step_response_vmmigration_v1alpha1.dart';

/// CycleStep holds information about a step progress.
class const CycleStepResponseVmmigrationV1alpha1({
  /// The time the cycle step has ended.
  required final pulumi.Input<String> endTime,

  /// Initializing replication step.
  required final pulumi.Input<Map<String, dynamic>> initializingReplication,

  /// Post processing step.
  required final pulumi.Input<Map<String, dynamic>> postProcessing,

  /// Replicating step.
  required final pulumi.Input<ReplicatingStepResponseVmmigrationV1alpha1>
  replicating,

  /// The time the cycle step has started.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': endTime,
      'initializingReplication': initializingReplication,
      'postProcessing': postProcessing,
      'replicating':
          pulumi.Input.mapInputValue<
            ReplicatingStepResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(replicating, (value) => value.toMap()),
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      initializingReplication: pulumi.decodeInput(
        map['initializingReplication'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      postProcessing: pulumi.decodeInput(
        map['postProcessing'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      replicating: pulumi.decodeObjectInput(
        map['replicating'],
        ReplicatingStepResponseVmmigrationV1alpha1.fromMap,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
