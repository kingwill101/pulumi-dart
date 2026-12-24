// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_contacts_rotation_recurrence_shift_coverage_coverage_time_end.dart';
import 'get_contacts_rotation_recurrence_shift_coverage_coverage_time_start.dart';

class const GetContactsRotationRecurrenceShiftCoverageCoverageTime({
  required final pulumi.Input<
    List<GetContactsRotationRecurrenceShiftCoverageCoverageTimeEnd>
  >
  ends,
  required final pulumi.Input<
    List<GetContactsRotationRecurrenceShiftCoverageCoverageTimeStart>
  >
  starts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ends':
          pulumi.Input.mapInputValue<
            List<GetContactsRotationRecurrenceShiftCoverageCoverageTimeEnd>,
            List<Map<String, dynamic>>
          >(
            ends,
            (value) =>
                pulumi.Input.encodeList<
                  GetContactsRotationRecurrenceShiftCoverageCoverageTimeEnd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'starts':
          pulumi.Input.mapInputValue<
            List<GetContactsRotationRecurrenceShiftCoverageCoverageTimeStart>,
            List<Map<String, dynamic>>
          >(
            starts,
            (value) =>
                pulumi.Input.encodeList<
                  GetContactsRotationRecurrenceShiftCoverageCoverageTimeStart,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ends: pulumi.decodeInput(
        map['ends'],
        (value) => pulumi.decodeObjectList(
          value,
          GetContactsRotationRecurrenceShiftCoverageCoverageTimeEnd.fromMap,
        ),
      ),
      starts: pulumi.decodeInput(
        map['starts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetContactsRotationRecurrenceShiftCoverageCoverageTimeStart.fromMap,
        ),
      ),
    );
  }
}
