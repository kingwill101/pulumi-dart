// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resources_get_deployment_stack_at_resource_group_args_doc}
/// Arguments for getDeploymentStackAtResourceGroup.
/// {@endtemplate}
/// {@macro pulumi_resources_get_deployment_stack_at_resource_group_args_doc}
class const GetDeploymentStackAtResourceGroupArgs({
  /// Name of the deployment stack.
  required final pulumi.Input<String> deploymentStackName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentStackName': deploymentStackName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentStackName: pulumi.decodeInput(
        map['deploymentStackName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
