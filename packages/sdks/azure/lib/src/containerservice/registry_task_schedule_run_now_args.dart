// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_registry_task_schedule_run_now_registry_task_schedule_run_now_args_doc}
/// The set of arguments for RegistryTaskScheduleRunNow.
/// {@endtemplate}
/// {@macro pulumi_containerservice_registry_task_schedule_run_now_registry_task_schedule_run_now_args_doc}
class const RegistryTaskScheduleRunNowArgs({
  /// The ID of the Container Registry Task that to be scheduled. Changing this forces a new Container Registry Task Schedule to be created.
  required final pulumi.Input<String> containerRegistryTaskId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerRegistryTaskId': containerRegistryTaskId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerRegistryTaskId: pulumi.decodeInput(
        map['containerRegistryTaskId'],
        pulumi.decodeString,
      ),
    );
  }
}
