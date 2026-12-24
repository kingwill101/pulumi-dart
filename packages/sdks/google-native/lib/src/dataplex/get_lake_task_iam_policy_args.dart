// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataplex_v1_get_lake_task_iam_policy_args_doc}
/// Arguments for getLakeTaskIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_dataplex_v1_get_lake_task_iam_policy_args_doc}
class const GetLakeTaskIamPolicyArgs({
  required final pulumi.Input<String> lakeId,
  required final pulumi.Input<String> location,
  final pulumi.Input<int?>? optionsRequestedPolicyVersion,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> taskId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lakeId': lakeId,
      'location': location,
      'optionsRequestedPolicyVersion': ?optionsRequestedPolicyVersion,
      'project': ?project,
      'taskId': taskId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lakeId: pulumi.decodeInput(map['lakeId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      optionsRequestedPolicyVersion: pulumi.decodeOptionalInput(
        map['optionsRequestedPolicyVersion'],
        pulumi.decodeInt,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      taskId: pulumi.decodeInput(map['taskId'], pulumi.decodeString),
    );
  }
}
