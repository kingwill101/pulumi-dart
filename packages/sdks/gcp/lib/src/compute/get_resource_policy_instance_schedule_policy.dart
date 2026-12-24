// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_resource_policy_instance_schedule_policy_vm_start_schedule.dart';
import 'get_resource_policy_instance_schedule_policy_vm_stop_schedule.dart';

class const GetResourcePolicyInstanceSchedulePolicy({
  /// The expiration time of the schedule. The timestamp is an RFC3339 string.
  required final pulumi.Input<String> expirationTime,

  /// The start time of the schedule. The timestamp is an RFC3339 string.
  required final pulumi.Input<String> startTime,

  /// Specifies the time zone to be used in interpreting the schedule. The value of this field must be a time zone name
  /// from the tz database: http://en.wikipedia.org/wiki/Tz_database.
  required final pulumi.Input<String> timeZone,

  /// Specifies the schedule for starting instances.
  required final pulumi.Input<
    List<GetResourcePolicyInstanceSchedulePolicyVmStartSchedule>
  >
  vmStartSchedules,

  /// Specifies the schedule for stopping instances.
  required final pulumi.Input<
    List<GetResourcePolicyInstanceSchedulePolicyVmStopSchedule>
  >
  vmStopSchedules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationTime': expirationTime,
      'startTime': startTime,
      'timeZone': timeZone,
      'vmStartSchedules':
          pulumi.Input.mapInputValue<
            List<GetResourcePolicyInstanceSchedulePolicyVmStartSchedule>,
            List<Map<String, dynamic>>
          >(
            vmStartSchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetResourcePolicyInstanceSchedulePolicyVmStartSchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vmStopSchedules':
          pulumi.Input.mapInputValue<
            List<GetResourcePolicyInstanceSchedulePolicyVmStopSchedule>,
            List<Map<String, dynamic>>
          >(
            vmStopSchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetResourcePolicyInstanceSchedulePolicyVmStopSchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationTime: pulumi.decodeInput(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
      vmStartSchedules: pulumi.decodeInput(
        map['vmStartSchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResourcePolicyInstanceSchedulePolicyVmStartSchedule.fromMap,
        ),
      ),
      vmStopSchedules: pulumi.decodeInput(
        map['vmStopSchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResourcePolicyInstanceSchedulePolicyVmStopSchedule.fromMap,
        ),
      ),
    );
  }
}
