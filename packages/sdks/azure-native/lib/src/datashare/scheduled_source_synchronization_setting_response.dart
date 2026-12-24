// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A type of synchronization setting based on schedule
class const ScheduledSourceSynchronizationSettingResponse({
  /// Kind of synchronization setting on share.
  /// Expected value is 'ScheduleBased'.
  required final pulumi.Input<String> kind,

  /// Recurrence Interval
  final pulumi.Input<String?>? recurrenceInterval,

  /// Synchronization time
  final pulumi.Input<String?>? synchronizationTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'recurrenceInterval': ?recurrenceInterval,
      'synchronizationTime': ?synchronizationTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      recurrenceInterval: pulumi.decodeOptionalInput(
        map['recurrenceInterval'],
        pulumi.decodeString,
      ),
      synchronizationTime: pulumi.decodeOptionalInput(
        map['synchronizationTime'],
        pulumi.decodeString,
      ),
    );
  }
}
