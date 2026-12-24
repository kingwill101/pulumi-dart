// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cron.dart';
import 'recurrence.dart';
import 'schedule_base.dart';

/// Compute start stop schedule properties
class const ComputeStartStopSchedule({
  /// [Required] The compute power action.
  final pulumi.Input<dynamic>? action,

  /// Required if triggerType is Cron.
  final pulumi.Input<Cron?>? cron,

  /// Required if triggerType is Recurrence.
  final pulumi.Input<Recurrence?>? recurrence,

  /// [Deprecated] Not used any more.
  final pulumi.Input<ScheduleBase?>? schedule,

  /// Is the schedule enabled or disabled?
  final pulumi.Input<dynamic>? status,

  /// [Required] The schedule trigger type.
  final pulumi.Input<dynamic>? triggerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'cron': ?pulumi.Input.mapOptionalInputValue<Cron, Map<String, dynamic>>(
        cron,
        (value) => value.toMap(),
      ),
      'recurrence':
          ?pulumi.Input.mapOptionalInputValue<Recurrence, Map<String, dynamic>>(
            recurrence,
            (value) => value.toMap(),
          ),
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduleBase,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'status': ?status,
      'triggerType': ?triggerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], (value) => value),
      cron: pulumi.decodeOptionalObjectInput(map['cron'], Cron.fromMap),
      recurrence: pulumi.decodeOptionalObjectInput(
        map['recurrence'],
        Recurrence.fromMap,
      ),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        ScheduleBase.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      triggerType: pulumi.decodeOptionalInput(
        map['triggerType'],
        (value) => value,
      ),
    );
  }
}
