// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resources_get_deployment_stacks_what_if_results_at_management_group_args_doc}
/// Arguments for getDeploymentStacksWhatIfResultsAtManagementGroup.
/// {@endtemplate}
/// {@macro pulumi_resources_get_deployment_stacks_what_if_results_at_management_group_args_doc}
class const GetDeploymentStacksWhatIfResultsAtManagementGroupArgs({
  /// Name of the deployment stack what-if result.
  required final pulumi.Input<String> deploymentStacksWhatIfResultName,

  /// The management group ID.
  required final pulumi.Input<String> managementGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentStacksWhatIfResultName': deploymentStacksWhatIfResultName,
      'managementGroupId': managementGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentStacksWhatIfResultName: pulumi.decodeInput(
        map['deploymentStacksWhatIfResultName'],
        pulumi.decodeString,
      ),
      managementGroupId: pulumi.decodeInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
