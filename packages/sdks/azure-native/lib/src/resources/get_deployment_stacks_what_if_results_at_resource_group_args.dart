// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resources_get_deployment_stacks_what_if_results_at_resource_group_args_doc}
/// Arguments for getDeploymentStacksWhatIfResultsAtResourceGroup.
/// {@endtemplate}
/// {@macro pulumi_resources_get_deployment_stacks_what_if_results_at_resource_group_args_doc}
class const GetDeploymentStacksWhatIfResultsAtResourceGroupArgs({
  /// Name of the deployment stack what-if result.
  required final pulumi.Input<String> deploymentStacksWhatIfResultName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentStacksWhatIfResultName': deploymentStacksWhatIfResultName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentStacksWhatIfResultName: pulumi.decodeInput(
        map['deploymentStacksWhatIfResultName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
