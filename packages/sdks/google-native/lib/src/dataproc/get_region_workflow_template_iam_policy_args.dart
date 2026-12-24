// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataproc_v1_get_region_workflow_template_iam_policy_args_doc}
/// Arguments for getRegionWorkflowTemplateIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_dataproc_v1_get_region_workflow_template_iam_policy_args_doc}
class const GetRegionWorkflowTemplateIamPolicyArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> regionId,
  required final pulumi.Input<String> workflowTemplateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'regionId': regionId,
      'workflowTemplateId': workflowTemplateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      regionId: pulumi.decodeInput(map['regionId'], pulumi.decodeString),
      workflowTemplateId: pulumi.decodeInput(
        map['workflowTemplateId'],
        pulumi.decodeString,
      ),
    );
  }
}
