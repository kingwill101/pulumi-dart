// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_core_get_resource_group_template_deployment_get_resource_group_template_deployment_args_doc}
/// Arguments for getResourceGroupTemplateDeployment.
/// {@endtemplate}
/// {@macro pulumi_core_get_resource_group_template_deployment_get_resource_group_template_deployment_args_doc}
class const GetResourceGroupTemplateDeploymentArgs({
  /// The name of this Resource Group Template Deployment.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group to which the Resource Group Template Deployment was applied.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
