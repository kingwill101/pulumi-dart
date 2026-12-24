// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'worker_cron_trigger_schedule.dart';

/// {@template pulumi_index_worker_cron_trigger_worker_cron_trigger_args_doc}
/// The set of arguments for WorkerCronTrigger.
/// {@endtemplate}
/// {@macro pulumi_index_worker_cron_trigger_worker_cron_trigger_args_doc}
class const WorkerCronTriggerArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<List<WorkerCronTriggerSchedule>> schedules,

  /// Name of the script.
  required final pulumi.Input<String> scriptName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'schedules':
          pulumi.Input.mapInputValue<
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
      'scriptName': scriptName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      schedules: pulumi.decodeInput(
        map['schedules'],
        (value) =>
            pulumi.decodeObjectList(value, WorkerCronTriggerSchedule.fromMap),
      ),
      scriptName: pulumi.decodeInput(map['scriptName'], pulumi.decodeString),
    );
  }
}
