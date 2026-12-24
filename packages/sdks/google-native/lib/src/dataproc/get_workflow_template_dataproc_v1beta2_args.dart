// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataproc_v1beta2_get_workflow_template_dataproc_v1beta2_args_doc}
/// Arguments for getWorkflowTemplate.
/// {@endtemplate}
/// {@macro pulumi_dataproc_v1beta2_get_workflow_template_dataproc_v1beta2_args_doc}
class const GetWorkflowTemplateDataprocV1beta2Args({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  final pulumi.Input<int?>? version,
  required final pulumi.Input<String> workflowTemplateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'version': ?version,
      'workflowTemplateId': workflowTemplateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
      workflowTemplateId: pulumi.decodeInput(
        map['workflowTemplateId'],
        pulumi.decodeString,
      ),
    );
  }
}
