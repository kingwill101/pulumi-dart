// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_hours_of_operation_config_end_time.dart';
import 'get_hours_of_operation_config_start_time.dart';

class const GetHoursOfOperationConfig({
  /// Day that the hours of operation applies to.
  required final pulumi.Input<String> day,

  /// End time block specifies the time that your contact center closes. The `endTime` is documented below.
  required final pulumi.Input<List<GetHoursOfOperationConfigEndTime>> endTimes,

  /// Start time block specifies the time that your contact center opens. The `startTime` is documented below.
  required final pulumi.Input<List<GetHoursOfOperationConfigStartTime>>
  startTimes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'day': day,
      'endTimes':
          pulumi.Input.mapInputValue<
            List<GetHoursOfOperationConfigEndTime>,
            List<Map<String, dynamic>>
          >(
            endTimes,
            (value) =>
                pulumi.Input.encodeList<
                  GetHoursOfOperationConfigEndTime,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'startTimes':
          pulumi.Input.mapInputValue<
            List<GetHoursOfOperationConfigStartTime>,
            List<Map<String, dynamic>>
          >(
            startTimes,
            (value) =>
                pulumi.Input.encodeList<
                  GetHoursOfOperationConfigStartTime,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeInput(map['day'], pulumi.decodeString),
      endTimes: pulumi.decodeInput(
        map['endTimes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetHoursOfOperationConfigEndTime.fromMap,
        ),
      ),
      startTimes: pulumi.decodeInput(
        map['startTimes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetHoursOfOperationConfigStartTime.fromMap,
        ),
      ),
    );
  }
}
