// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contacts_rotation_recurrence_shift_coverage_coverage_time.dart';

class const ContactsRotationRecurrenceShiftCoverage({
  /// (Required) Information about when an on-call shift begins and ends. See Coverage Times for more details.
  required final pulumi.Input<
    List<ContactsRotationRecurrenceShiftCoverageCoverageTime>
  >
  coverageTimes,
  required final pulumi.Input<String> mapBlockKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coverageTimes':
          pulumi.Input.mapInputValue<
            List<ContactsRotationRecurrenceShiftCoverageCoverageTime>,
            List<Map<String, dynamic>>
          >(
            coverageTimes,
            (value) =>
                pulumi.Input.encodeList<
                  ContactsRotationRecurrenceShiftCoverageCoverageTime,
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
          ContactsRotationRecurrenceShiftCoverageCoverageTime.fromMap,
        ),
      ),
      mapBlockKey: pulumi.decodeInput(map['mapBlockKey'], pulumi.decodeString),
    );
  }
}
