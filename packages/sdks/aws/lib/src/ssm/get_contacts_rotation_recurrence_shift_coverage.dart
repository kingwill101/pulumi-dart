// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_contacts_rotation_recurrence_shift_coverage_coverage_time.dart';

class const GetContactsRotationRecurrenceShiftCoverage({
  required final pulumi.Input<
    List<GetContactsRotationRecurrenceShiftCoverageCoverageTime>
  >
  coverageTimes,
  required final pulumi.Input<String> mapBlockKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coverageTimes':
          pulumi.Input.mapInputValue<
            List<GetContactsRotationRecurrenceShiftCoverageCoverageTime>,
            List<Map<String, dynamic>>
          >(
            coverageTimes,
            (value) =>
                pulumi.Input.encodeList<
                  GetContactsRotationRecurrenceShiftCoverageCoverageTime,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mapBlockKey': mapBlockKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coverageTimes: pulumi.decodeInput(
        map['coverageTimes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetContactsRotationRecurrenceShiftCoverageCoverageTime.fromMap,
        ),
      ),
      mapBlockKey: pulumi.decodeInput(map['mapBlockKey'], pulumi.decodeString),
    );
  }
}
