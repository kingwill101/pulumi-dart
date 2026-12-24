// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schedule_flexible_time_window.dart';
import 'schedule_target.dart';

/// Input properties used for looking up and filtering Schedule resources.
class const ScheduleState({
  /// Action that applies to the schedule after completing invocation of the target. Valid values are `NONE` and `DELETE`. Defaults to `NONE`.
  final pulumi.Input<String?>? actionAfterCompletion,

  /// ARN of the schedule.
  final pulumi.Input<String?>? arn,

  /// Brief description of the schedule.
  final pulumi.Input<String?>? description,

  /// The date, in UTC, before which the schedule can invoke its target. Depending on the schedule's recurrence expression, invocations might stop on, or before, the end date you specify. EventBridge Scheduler ignores the end date for one-time schedules. Example: `2030-01-01T01:00:00Z`.
  final pulumi.Input<String?>? endDate,

  /// Configures a time window during which EventBridge Scheduler invokes the schedule. Detailed below.
  final pulumi.Input<ScheduleFlexibleTimeWindow?>? flexibleTimeWindow,

  /// Name of the schedule group to associate with this schedule. When omitted, the `default` schedule group is used.
  final pulumi.Input<String?>? groupName,

  /// ARN for the customer managed KMS key that EventBridge Scheduler will use to encrypt and decrypt your data.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Name of the schedule. If omitted, the provider will assign a random, unique name. Conflicts with `namePrefix`.
  final pulumi.Input<String?>? name,

  /// Creates a unique name beginning with the specified prefix. Conflicts with `name`.
  final pulumi.Input<String?>? namePrefix,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Defines when the schedule runs. Read more in [Schedule types on EventBridge Scheduler](https://docs.aws.amazon.com/scheduler/latest/UserGuide/schedule-types.html).
  final pulumi.Input<String?>? scheduleExpression,

  /// Timezone in which the scheduling expression is evaluated. Defaults to `UTC`. Example: `Australia/Sydney`.
  final pulumi.Input<String?>? scheduleExpressionTimezone,

  /// The date, in UTC, after which the schedule can begin invoking its target. Depending on the schedule's recurrence expression, invocations might occur on, or after, the start date you specify. EventBridge Scheduler ignores the start date for one-time schedules. Example: `2030-01-01T01:00:00Z`.
  final pulumi.Input<String?>? startDate,

  /// Specifies whether the schedule is enabled or disabled. One of: `ENABLED` (default), `DISABLED`.
  final pulumi.Input<String?>? state,

  /// Configures the target of the schedule. Detailed below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<ScheduleTarget?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionAfterCompletion': ?actionAfterCompletion,
      'arn': ?arn,
      'description': ?description,
      'endDate': ?endDate,
      'flexibleTimeWindow':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduleFlexibleTimeWindow,
            Map<String, dynamic>
          >(flexibleTimeWindow, (value) => value.toMap()),
      'groupName': ?groupName,
      'kmsKeyArn': ?kmsKeyArn,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'region': ?region,
      'scheduleExpression': ?scheduleExpression,
      'scheduleExpressionTimezone': ?scheduleExpressionTimezone,
      'startDate': ?startDate,
      'state': ?state,
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduleTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionAfterCompletion: pulumi.decodeOptionalInput(
        map['actionAfterCompletion'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endDate: pulumi.decodeOptionalInput(map['endDate'], pulumi.decodeString),
      flexibleTimeWindow: pulumi.decodeOptionalObjectInput(
        map['flexibleTimeWindow'],
        ScheduleFlexibleTimeWindow.fromMap,
      ),
      groupName: pulumi.decodeOptionalInput(
        map['groupName'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scheduleExpression: pulumi.decodeOptionalInput(
        map['scheduleExpression'],
        pulumi.decodeString,
      ),
      scheduleExpressionTimezone: pulumi.decodeOptionalInput(
        map['scheduleExpressionTimezone'],
        pulumi.decodeString,
      ),
      startDate: pulumi.decodeOptionalInput(
        map['startDate'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        ScheduleTarget.fromMap,
      ),
    );
  }
}
