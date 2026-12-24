// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const QueryTimelineSampleResponse({
  /// Total number of units currently being processed by workers. This does not correspond directly to slot usage. This is the largest value observed since the last sample.
  required final pulumi.Input<String> activeUnits,

  /// Total parallel units of work completed by this query.
  required final pulumi.Input<String> completedUnits,

  /// Milliseconds elapsed since the start of query execution.
  required final pulumi.Input<String> elapsedMs,

  /// Units of work that can be scheduled immediately. Providing additional slots for these units of work will speed up the query, provided no other query in the reservation needs additional slots.
  required final pulumi.Input<String> estimatedRunnableUnits,

  /// Total units of work remaining for the query. This number can be revised (increased or decreased) while the query is running.
  required final pulumi.Input<String> pendingUnits,

  /// Cumulative slot-ms consumed by the query.
  required final pulumi.Input<String> totalSlotMs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeUnits': activeUnits,
      'completedUnits': completedUnits,
      'elapsedMs': elapsedMs,
      'estimatedRunnableUnits': estimatedRunnableUnits,
      'pendingUnits': pendingUnits,
      'totalSlotMs': totalSlotMs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeUnits: pulumi.decodeInput(map['activeUnits'], pulumi.decodeString),
      completedUnits: pulumi.decodeInput(
        map['completedUnits'],
        pulumi.decodeString,
      ),
      elapsedMs: pulumi.decodeInput(map['elapsedMs'], pulumi.decodeString),
      estimatedRunnableUnits: pulumi.decodeInput(
        map['estimatedRunnableUnits'],
        pulumi.decodeString,
      ),
      pendingUnits: pulumi.decodeInput(
        map['pendingUnits'],
        pulumi.decodeString,
      ),
      totalSlotMs: pulumi.decodeInput(map['totalSlotMs'], pulumi.decodeString),
    );
  }
}
