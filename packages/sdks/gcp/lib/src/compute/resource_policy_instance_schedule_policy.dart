// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_instance_schedule_policy_vm_start_schedule.dart';
import 'resource_policy_instance_schedule_policy_vm_stop_schedule.dart';

class const ResourcePolicyInstanceSchedulePolicy({
  /// The expiration time of the schedule. The timestamp is an RFC3339 string.
  final pulumi.Input<String?>? expirationTime,

  /// The start time of the schedule. The timestamp is an RFC3339 string.
  final pulumi.Input<String?>? startTime,

  /// Specifies the time zone to be used in interpreting the schedule. The value of this field must be a time zone name
  /// from the tz database: http://en.wikipedia.org/wiki/Tz_database.
  required final pulumi.Input<String> timeZone,

  /// Specifies the schedule for starting instances.
  /// Structure is documented below.
  final pulumi.Input<ResourcePolicyInstanceSchedulePolicyVmStartSchedule?>?
  vmStartSchedule,

  /// Specifies the schedule for stopping instances.
  /// Structure is documented below.
  final pulumi.Input<ResourcePolicyInstanceSchedulePolicyVmStopSchedule?>?
  vmStopSchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationTime': ?expirationTime,
      'startTime': ?startTime,
      'timeZone': timeZone,
      'vmStartSchedule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicyInstanceSchedulePolicyVmStartSchedule,
            Map<String, dynamic>
          >(vmStartSchedule, (value) => value.toMap()),
      'vmStopSchedule':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicyInstanceSchedulePolicyVmStopSchedule,
            Map<String, dynamic>
          >(vmStopSchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationTime: pulumi.decodeOptionalInput(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
      vmStartSchedule: pulumi.decodeOptionalObjectInput(
        map['vmStartSchedule'],
        ResourcePolicyInstanceSchedulePolicyVmStartSchedule.fromMap,
      ),
      vmStopSchedule: pulumi.decodeOptionalObjectInput(
        map['vmStopSchedule'],
        ResourcePolicyInstanceSchedulePolicyVmStopSchedule.fromMap,
      ),
    );
  }
}
