// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resources_get_deployment_stack_at_management_group_args_doc}
/// Arguments for getDeploymentStackAtManagementGroup.
/// {@endtemplate}
/// {@macro pulumi_resources_get_deployment_stack_at_management_group_args_doc}
class const GetDeploymentStackAtManagementGroupArgs({
  /// Name of the deployment stack.
  required final pulumi.Input<String> deploymentStackName,

  /// The management group ID.
  required final pulumi.Input<String> managementGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentStackName': deploymentStackName,
      'managementGroupId': managementGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentStackName: pulumi.decodeInput(
        map['deploymentStackName'],
        pulumi.decodeString,
      ),
      managementGroupId: pulumi.decodeInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
