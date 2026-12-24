// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resources_get_deployment_at_management_group_scope_args_doc}
/// Arguments for getDeploymentAtManagementGroupScope.
/// {@endtemplate}
/// {@macro pulumi_resources_get_deployment_at_management_group_scope_args_doc}
class const GetDeploymentAtManagementGroupScopeArgs({
  /// The name of the deployment.
  required final pulumi.Input<String> deploymentName,

  /// The management group ID.
  required final pulumi.Input<String> groupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentName': deploymentName,
      'groupId': groupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentName: pulumi.decodeInput(
        map['deploymentName'],
        pulumi.decodeString,
      ),
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
    );
  }
}
