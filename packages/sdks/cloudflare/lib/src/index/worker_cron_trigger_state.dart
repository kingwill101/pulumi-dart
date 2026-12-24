// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'worker_cron_trigger_schedule.dart';

/// Input properties used for looking up and filtering WorkerCronTrigger resources.
class const WorkerCronTriggerState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<List<WorkerCronTriggerSchedule>?>? schedules,

  /// Name of the script.
  final pulumi.Input<String?>? scriptName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'schedules':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerCronTriggerSchedule>,
            List<Map<String, dynamic>>
          >(
            schedules,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerCronTriggerSchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scriptName': ?scriptName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      schedules: pulumi.decodeOptionalInput(
        map['schedules'],
        (value) =>
            pulumi.decodeObjectList(value, WorkerCronTriggerSchedule.fromMap),
      ),
      scriptName: pulumi.decodeOptionalInput(
        map['scriptName'],
        pulumi.decodeString,
      ),
    );
  }
}
