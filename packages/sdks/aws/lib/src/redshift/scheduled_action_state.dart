// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduled_action_target_action.dart';

/// Input properties used for looking up and filtering ScheduledAction resources.
class const ScheduledActionState({
  /// The description of the scheduled action.
  final pulumi.Input<String?>? description,

  /// Whether to enable the scheduled action. Default is `true` .
  final pulumi.Input<bool?>? enable,

  /// The end time in UTC when the schedule is active, in UTC RFC3339 format(for example, YYYY-MM-DDTHH:MM:SSZ).
  final pulumi.Input<String?>? endTime,

  /// The IAM role to assume to run the scheduled action.
  final pulumi.Input<String?>? iamRole,

  /// The scheduled action name.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The schedule of action. The schedule is defined format of "at expression" or "cron expression", for example `at(2016-03-04T17:27:00)` or `cron(0 10 ? * MON *)`. See [Scheduled Action](https://docs.aws.amazon.com/redshift/latest/APIReference/API_ScheduledAction.html) for more information.
  final pulumi.Input<String?>? schedule,

  /// The start time in UTC when the schedule is active, in UTC RFC3339 format(for example, YYYY-MM-DDTHH:MM:SSZ).
  final pulumi.Input<String?>? startTime,

  /// Target action. Documented below.
  final pulumi.Input<ScheduledActionTargetAction?>? targetAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'enable': ?enable,
      'endTime': ?endTime,
      'iamRole': ?iamRole,
      'name': ?name,
      'region': ?region,
      'schedule': ?schedule,
      'startTime': ?startTime,
      'targetAction':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduledActionTargetAction,
            Map<String, dynamic>
          >(targetAction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeBool),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      iamRole: pulumi.decodeOptionalInput(map['iamRole'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      schedule: pulumi.decodeOptionalInput(
        map['schedule'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      targetAction: pulumi.decodeOptionalObjectInput(
        map['targetAction'],
        ScheduledActionTargetAction.fromMap,
      ),
    );
  }
}
