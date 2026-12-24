// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_get_project_policy_args_doc}
/// Arguments for getProjectPolicy.
/// {@endtemplate}
/// {@macro pulumi_devcenter_get_project_policy_args_doc}
class const GetProjectPolicyArgs({
  /// The name of the devcenter.
  required final pulumi.Input<String> devCenterName,

  /// The name of the project policy.
  required final pulumi.Input<String> projectPolicyName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devCenterName': devCenterName,
      'projectPolicyName': projectPolicyName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devCenterName: pulumi.decodeInput(
        map['devCenterName'],
        pulumi.decodeString,
      ),
      projectPolicyName: pulumi.decodeInput(
        map['projectPolicyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
