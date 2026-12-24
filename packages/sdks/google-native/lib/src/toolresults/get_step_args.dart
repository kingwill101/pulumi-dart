// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_toolresults_v1beta3_get_step_args_doc}
/// Arguments for getStep.
/// {@endtemplate}
/// {@macro pulumi_toolresults_v1beta3_get_step_args_doc}
class const GetStepArgs({
  required final pulumi.Input<String> executionId,
  required final pulumi.Input<String> historyId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> stepId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionId': executionId,
      'historyId': historyId,
      'project': ?project,
      'stepId': stepId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionId: pulumi.decodeInput(map['executionId'], pulumi.decodeString),
      historyId: pulumi.decodeInput(map['historyId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      stepId: pulumi.decodeInput(map['stepId'], pulumi.decodeString),
    );
  }
}
