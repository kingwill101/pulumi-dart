// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudtasks_v2beta3_get_task_cloudtasks_v2beta3_args_doc}
/// Arguments for getTask.
/// {@endtemplate}
/// {@macro pulumi_cloudtasks_v2beta3_get_task_cloudtasks_v2beta3_args_doc}
class const GetTaskCloudtasksV2beta3Args({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> queueId,
  final pulumi.Input<String?>? responseView,
  required final pulumi.Input<String> taskId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'queueId': queueId,
      'responseView': ?responseView,
      'taskId': taskId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      queueId: pulumi.decodeInput(map['queueId'], pulumi.decodeString),
      responseView: pulumi.decodeOptionalInput(
        map['responseView'],
        pulumi.decodeString,
      ),
      taskId: pulumi.decodeInput(map['taskId'], pulumi.decodeString),
    );
  }
}
