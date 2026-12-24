// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_instance_schedule_policy_schedule_response_compute_v1.dart';

/// An InstanceSchedulePolicy specifies when and how frequent certain operations are performed on the instance.
class const ResourcePolicyInstanceSchedulePolicyResponseComputeV1({
  /// The expiration time of the schedule. The timestamp is an RFC3339 string.
  required final pulumi.Input<String> expirationTime,

  /// The start time of the schedule. The timestamp is an RFC3339 string.
  required final pulumi.Input<String> startTime,

  /// Specifies the time zone to be used in interpreting Schedule.schedule. The value of this field must be a time zone name from the tz database: https://wikipedia.org/wiki/Tz_database.
  required final pulumi.Input<String> timeZone,

  /// Specifies the schedule for starting instances.
  required final pulumi.Input<
    ResourcePolicyInstanceSchedulePolicyScheduleResponseComputeV1
  >
  vmStartSchedule,

  /// Specifies the schedule for stopping instances.
  required final pulumi.Input<
    ResourcePolicyInstanceSchedulePolicyScheduleResponseComputeV1
  >
  vmStopSchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationTime': expirationTime,
      'startTime': startTime,
      'timeZone': timeZone,
      'vmStartSchedule':
          pulumi.Input.mapInputValue<
            ResourcePolicyInstanceSchedulePolicyScheduleResponseComputeV1,
            Map<String, dynamic>
          >(vmStartSchedule, (value) => value.toMap()),
      'vmStopSchedule':
          pulumi.Input.mapInputValue<
            ResourcePolicyInstanceSchedulePolicyScheduleResponseComputeV1,
            Map<String, dynamic>
          >(vmStopSchedule, (value) => value.toMap()),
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
      vmStartSchedule: pulumi.decodeObjectInput(
        map['vmStartSchedule'],
        ResourcePolicyInstanceSchedulePolicyScheduleResponseComputeV1.fromMap,
      ),
      vmStopSchedule: pulumi.decodeObjectInput(
        map['vmStopSchedule'],
        ResourcePolicyInstanceSchedulePolicyScheduleResponseComputeV1.fromMap,
      ),
    );
  }
}
