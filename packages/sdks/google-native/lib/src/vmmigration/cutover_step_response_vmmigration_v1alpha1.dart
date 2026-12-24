// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_cycle_response_vmmigration_v1alpha1.dart';

/// CutoverStep holds information about the cutover step progress.
class const CutoverStepResponseVmmigrationV1alpha1({
  /// The time the step has ended.
  required final pulumi.Input<String> endTime,

  /// Final sync step.
  required final pulumi.Input<ReplicationCycleResponseVmmigrationV1alpha1>
  finalSync,

  /// Instantiating migrated VM step.
  required final pulumi.Input<Map<String, dynamic>> instantiatingMigratedVm,

  /// Preparing VM disks step.
  required final pulumi.Input<Map<String, dynamic>> preparingVmDisks,

  /// A replication cycle prior cutover step.
  required final pulumi.Input<ReplicationCycleResponseVmmigrationV1alpha1>
  previousReplicationCycle,

  /// Shutting down VM step.
  required final pulumi.Input<Map<String, dynamic>> shuttingDownSourceVm,

  /// The time the step has started.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': endTime,
      'finalSync':
          pulumi.Input.mapInputValue<
            ReplicationCycleResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(finalSync, (value) => value.toMap()),
      'instantiatingMigratedVm': instantiatingMigratedVm,
      'preparingVmDisks': preparingVmDisks,
      'previousReplicationCycle':
          pulumi.Input.mapInputValue<
            ReplicationCycleResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(previousReplicationCycle, (value) => value.toMap()),
      'shuttingDownSourceVm': shuttingDownSourceVm,
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      finalSync: pulumi.decodeObjectInput(
        map['finalSync'],
        ReplicationCycleResponseVmmigrationV1alpha1.fromMap,
      ),
      instantiatingMigratedVm: pulumi.decodeInput(
        map['instantiatingMigratedVm'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      preparingVmDisks: pulumi.decodeInput(
        map['preparingVmDisks'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      previousReplicationCycle: pulumi.decodeObjectInput(
        map['previousReplicationCycle'],
        ReplicationCycleResponseVmmigrationV1alpha1.fromMap,
      ),
      shuttingDownSourceVm: pulumi.decodeInput(
        map['shuttingDownSourceVm'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
