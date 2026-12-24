// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hours_of_operation_config_end_time.dart';
import 'hours_of_operation_config_start_time.dart';

class const HoursOfOperationConfig({
  /// Specifies the day that the hours of operation applies to.
  required final pulumi.Input<String> day,

  /// A end time block specifies the time that your contact center closes. The `endTime` is documented below.
  required final pulumi.Input<HoursOfOperationConfigEndTime> endTime,

  /// A start time block specifies the time that your contact center opens. The `startTime` is documented below.
  required final pulumi.Input<HoursOfOperationConfigStartTime> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'day': day,
      'endTime':
          pulumi.Input.mapInputValue<
            HoursOfOperationConfigEndTime,
            Map<String, dynamic>
          >(endTime, (value) => value.toMap()),
      'startTime':
          pulumi.Input.mapInputValue<
            HoursOfOperationConfigStartTime,
            Map<String, dynamic>
          >(startTime, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeInput(map['day'], pulumi.decodeString),
      endTime: pulumi.decodeObjectInput(
        map['endTime'],
        HoursOfOperationConfigEndTime.fromMap,
      ),
      startTime: pulumi.decodeObjectInput(
        map['startTime'],
        HoursOfOperationConfigStartTime.fromMap,
      ),
    );
  }
}
