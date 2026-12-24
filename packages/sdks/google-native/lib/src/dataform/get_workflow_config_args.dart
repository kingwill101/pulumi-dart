// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataform_v1beta1_get_workflow_config_args_doc}
/// Arguments for getWorkflowConfig.
/// {@endtemplate}
/// {@macro pulumi_dataform_v1beta1_get_workflow_config_args_doc}
class const GetWorkflowConfigArgs({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> repositoryId,
  required final pulumi.Input<String> workflowConfigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'repositoryId': repositoryId,
      'workflowConfigId': workflowConfigId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeInput(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      workflowConfigId: pulumi.decodeInput(
        map['workflowConfigId'],
        pulumi.decodeString,
      ),
    );
  }
}
