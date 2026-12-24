// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_recurrence_schedule.dart';

/// {@template pulumi_logicapps_trigger_recurrence_trigger_recurrence_args_doc}
/// The set of arguments for TriggerRecurrence.
/// {@endtemplate}
/// {@macro pulumi_logicapps_trigger_recurrence_trigger_recurrence_args_doc}
class const TriggerRecurrenceArgs({
  /// Specifies the Frequency at which this Trigger should be run. Possible values include `Month`, `Week`, `Day`, `Hour`, `Minute` and `Second`.
  required final pulumi.Input<String> frequency,

  /// Specifies interval used for the Frequency, for example a value of `4` for `interval` and `hour` for `frequency` would run the Trigger every 4 hours.
  required final pulumi.Input<int> interval,

  /// Specifies the ID of the Logic App Workflow. Changing this forces a new resource to be created.
  required final pulumi.Input<String> logicAppId,

  /// Specifies the name of the Recurrence Triggers to be created within the Logic App Workflow. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** This name must be unique across all Triggers within the Logic App Workflow.
  final pulumi.Input<String?>? name,

  /// A `schedule` block as specified below.
  final pulumi.Input<TriggerRecurrenceSchedule?>? schedule,

  /// Specifies the start date and time for this trigger in RFC3339 format: `2000-01-02T03:04:05Z`.
  final pulumi.Input<String?>? startTime,

  /// Specifies the time zone for this trigger. Supported time zone options are listed [here](https://support.microsoft.com/en-us/help/973627/microsoft-time-zone-index-values)
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frequency': frequency,
      'interval': interval,
      'logicAppId': logicAppId,
      'name': ?name,
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            TriggerRecurrenceSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'startTime': ?startTime,
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
      logicAppId: pulumi.decodeInput(map['logicAppId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        TriggerRecurrenceSchedule.fromMap,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
