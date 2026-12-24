// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workflowexecutions_v1beta_get_execution_workflowexecutions_v1beta_args_doc}
/// Arguments for getExecution.
/// {@endtemplate}
/// {@macro pulumi_workflowexecutions_v1beta_get_execution_workflowexecutions_v1beta_args_doc}
class const GetExecutionWorkflowexecutionsV1betaArgs({
  required final pulumi.Input<String> executionId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  final pulumi.Input<String?>? view,
  required final pulumi.Input<String> workflowId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionId': executionId,
      'location': location,
      'project': ?project,
      'view': ?view,
      'workflowId': workflowId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionId: pulumi.decodeInput(map['executionId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      view: pulumi.decodeOptionalInput(map['view'], pulumi.decodeString),
      workflowId: pulumi.decodeInput(map['workflowId'], pulumi.decodeString),
    );
  }
}
