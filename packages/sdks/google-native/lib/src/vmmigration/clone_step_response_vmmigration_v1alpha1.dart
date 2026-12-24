// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// CloneStep holds information about the clone step progress.
class const CloneStepResponseVmmigrationV1alpha1({
  /// Adapting OS step.
  required final pulumi.Input<Map<String, dynamic>> adaptingOs,

  /// The time the step has ended.
  required final pulumi.Input<String> endTime,

  /// Instantiating migrated VM step.
  required final pulumi.Input<Map<String, dynamic>> instantiatingMigratedVm,

  /// Preparing VM disks step.
  required final pulumi.Input<Map<String, dynamic>> preparingVmDisks,

  /// The time the step has started.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adaptingOs': adaptingOs,
      'endTime': endTime,
      'instantiatingMigratedVm': instantiatingMigratedVm,
      'preparingVmDisks': preparingVmDisks,
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adaptingOs: pulumi.decodeInput(
        map['adaptingOs'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      instantiatingMigratedVm: pulumi.decodeInput(
        map['instantiatingMigratedVm'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      preparingVmDisks: pulumi.decodeInput(
        map['preparingVmDisks'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
