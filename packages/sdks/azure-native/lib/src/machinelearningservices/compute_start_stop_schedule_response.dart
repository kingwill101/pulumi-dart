// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cron_response.dart';
import 'recurrence_response.dart';
import 'schedule_base_response.dart';

/// Compute start stop schedule properties
class const ComputeStartStopScheduleResponse({
  /// [Required] The compute power action.
  final pulumi.Input<String?>? action,

  /// Required if triggerType is Cron.
  final pulumi.Input<CronResponse?>? cron,

  /// A system assigned id for the schedule.
  required final pulumi.Input<String> id,

  /// The current deployment state of schedule.
  required final pulumi.Input<String> provisioningStatus,

  /// Required if triggerType is Recurrence.
  final pulumi.Input<RecurrenceResponse?>? recurrence,

  /// [Deprecated] Not used any more.
  final pulumi.Input<ScheduleBaseResponse?>? schedule,

  /// Is the schedule enabled or disabled?
  final pulumi.Input<String?>? status,

  /// [Required] The schedule trigger type.
  final pulumi.Input<String?>? triggerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'cron':
          ?pulumi.Input.mapOptionalInputValue<
            CronResponse,
            Map<String, dynamic>
          >(cron, (value) => value.toMap()),
      'id': id,
      'provisioningStatus': provisioningStatus,
      'recurrence':
          ?pulumi.Input.mapOptionalInputValue<
            RecurrenceResponse,
            Map<String, dynamic>
          >(recurrence, (value) => value.toMap()),
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduleBaseResponse,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'status': ?status,
      'triggerType': ?triggerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      cron: pulumi.decodeOptionalObjectInput(map['cron'], CronResponse.fromMap),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      provisioningStatus: pulumi.decodeInput(
        map['provisioningStatus'],
        pulumi.decodeString,
      ),
      recurrence: pulumi.decodeOptionalObjectInput(
        map['recurrence'],
        RecurrenceResponse.fromMap,
      ),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        ScheduleBaseResponse.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      triggerType: pulumi.decodeOptionalInput(
        map['triggerType'],
        pulumi.decodeString,
      ),
    );
  }
}
