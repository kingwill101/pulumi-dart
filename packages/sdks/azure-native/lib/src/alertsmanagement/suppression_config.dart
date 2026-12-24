// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'suppression_schedule.dart';

/// Suppression logic for a given action rule
class const SuppressionConfig({
  /// Specifies when the suppression should be applied
  required final pulumi.Input<dynamic> recurrenceType,

  /// suppression schedule configuration
  final pulumi.Input<SuppressionSchedule?>? schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recurrenceType': recurrenceType,
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            SuppressionSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recurrenceType: pulumi.decodeInput(
        map['recurrenceType'],
        (value) => value,
      ),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        SuppressionSchedule.fromMap,
      ),
    );
  }
}
