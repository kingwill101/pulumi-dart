// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataplex_get_task_iam_policy_get_task_iam_policy_args_doc}
/// Arguments for getTaskIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_dataplex_get_task_iam_policy_get_task_iam_policy_args_doc}
class const GetTaskIamPolicyArgs({
  /// The lake in which the task will be created in.
  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> lake,

  /// The location in which the task will be created in.
  /// Used to find the parent resource to bind the IAM policy to. If not specified,
  /// the value will be parsed from the identifier of the parent resource. If no location is provided in the parent identifier and no
  /// location is specified, it is taken from the provider configuration.
  final pulumi.Input<String?>? location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the project will be parsed from the identifier of the parent resource. If no project is provided in the parent identifier and no project is specified, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> taskId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lake': lake,
      'location': ?location,
      'project': ?project,
      'taskId': taskId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lake: pulumi.decodeInput(map['lake'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      taskId: pulumi.decodeInput(map['taskId'], pulumi.decodeString),
    );
  }
}
