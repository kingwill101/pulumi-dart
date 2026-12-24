// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy.dart';

/// {@template pulumi_devcenter_project_policy_args_doc}
/// The set of arguments for ProjectPolicy.
/// {@endtemplate}
/// {@macro pulumi_devcenter_project_policy_args_doc}
class const ProjectPolicyArgs({
  /// The name of the devcenter.
  required final pulumi.Input<String> devCenterName,

  /// The name of the project policy.
  final pulumi.Input<String?>? projectPolicyName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource policies that are a part of this project policy.
  final pulumi.Input<List<ResourcePolicy>?>? resourcePolicies,

  /// Resources that have access to the shared resources that are a part of this project policy.
  final pulumi.Input<List<String>?>? scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devCenterName': devCenterName,
      'projectPolicyName': ?projectPolicyName,
      'resourceGroupName': resourceGroupName,
      'resourcePolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourcePolicy>,
            List<Map<String, dynamic>>
          >(
            resourcePolicies,
            (value) =>
                pulumi.Input.encodeList<ResourcePolicy, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'scopes': ?scopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devCenterName: pulumi.decodeInput(
        map['devCenterName'],
        pulumi.decodeString,
      ),
      projectPolicyName: pulumi.decodeOptionalInput(
        map['projectPolicyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourcePolicies: pulumi.decodeOptionalInput(
        map['resourcePolicies'],
        (value) => pulumi.decodeObjectList(value, ResourcePolicy.fromMap),
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
