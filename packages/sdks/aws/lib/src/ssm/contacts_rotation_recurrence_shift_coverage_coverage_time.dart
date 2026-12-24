// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contacts_rotation_recurrence_shift_coverage_coverage_time_end.dart';
import 'contacts_rotation_recurrence_shift_coverage_coverage_time_start.dart';

class const ContactsRotationRecurrenceShiftCoverageCoverageTime({
  /// (Required) The end time of the on-call shift. See Hand Off Time for more details.
  final pulumi.Input<ContactsRotationRecurrenceShiftCoverageCoverageTimeEnd?>?
  end,

  /// (Required) The start time of the on-call shift. See Hand Off Time for more details.
  final pulumi.Input<ContactsRotationRecurrenceShiftCoverageCoverageTimeStart?>?
  start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'end':
          ?pulumi.Input.mapOptionalInputValue<
            ContactsRotationRecurrenceShiftCoverageCoverageTimeEnd,
            Map<String, dynamic>
          >(end, (value) => value.toMap()),
      'start':
          ?pulumi.Input.mapOptionalInputValue<
            ContactsRotationRecurrenceShiftCoverageCoverageTimeStart,
            Map<String, dynamic>
          >(start, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      end: pulumi.decodeOptionalObjectInput(
        map['end'],
        ContactsRotationRecurrenceShiftCoverageCoverageTimeEnd.fromMap,
      ),
      start: pulumi.decodeOptionalObjectInput(
        map['start'],
        ContactsRotationRecurrenceShiftCoverageCoverageTimeStart.fromMap,
      ),
    );
  }
}
