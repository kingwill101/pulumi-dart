// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_management_get_group_template_deployment_get_group_template_deployment_args_doc}
/// Arguments for getGroupTemplateDeployment.
/// {@endtemplate}
/// {@macro pulumi_management_get_group_template_deployment_get_group_template_deployment_args_doc}
class const GetGroupTemplateDeploymentArgs({
  /// The ID of the Management Group to which this template was applied.
  required final pulumi.Input<String> managementGroupId,

  /// The name of this Management Group Template Deployment.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementGroupId': managementGroupId,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementGroupId: pulumi.decodeInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
