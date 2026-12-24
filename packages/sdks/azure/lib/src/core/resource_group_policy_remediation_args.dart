// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_core_resource_group_policy_remediation_resource_group_policy_remediation_args_doc}
/// The set of arguments for ResourceGroupPolicyRemediation.
/// {@endtemplate}
/// {@macro pulumi_core_resource_group_policy_remediation_resource_group_policy_remediation_args_doc}
class const ResourceGroupPolicyRemediationArgs({
  /// A number between 0.0 to 1.0 representing the percentage failure threshold. The remediation will fail if the percentage of failed remediation operations (i.e. failed deployments) exceeds this threshold.
  final pulumi.Input<double?>? failurePercentage,

  /// A list of the resource locations that will be remediated.
  final pulumi.Input<List<String>?>? locationFilters,

  /// The name of the Policy Remediation. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Determines how many resources to remediate at any given time. Can be used to increase or reduce the pace of the remediation. If not provided, the default parallel deployments value is used.
  final pulumi.Input<int?>? parallelDeployments,

  /// The ID of the Policy Assignment that should be remediated.
  required final pulumi.Input<String> policyAssignmentId,

  /// The unique ID for the policy definition reference within the policy set definition that should be remediated. Required when the policy assignment being remediated assigns a policy set definition.
  final pulumi.Input<String?>? policyDefinitionReferenceId,

  /// Determines the max number of resources that can be remediated by the remediation job. If not provided, the default resource count is used.
  final pulumi.Input<int?>? resourceCount,

  /// The way that resources to remediate are discovered. Possible values are `ExistingNonCompliant`, `ReEvaluateCompliance`. Defaults to `ExistingNonCompliant`.
  final pulumi.Input<String?>? resourceDiscoveryMode,

  /// The Resource Group ID at which the Policy Remediation should be applied. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failurePercentage': ?failurePercentage,
      'locationFilters': ?locationFilters,
      'name': ?name,
      'parallelDeployments': ?parallelDeployments,
      'policyAssignmentId': policyAssignmentId,
      'policyDefinitionReferenceId': ?policyDefinitionReferenceId,
      'resourceCount': ?resourceCount,
      'resourceDiscoveryMode': ?resourceDiscoveryMode,
      'resourceGroupId': resourceGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failurePercentage: pulumi.decodeOptionalInput(
        map['failurePercentage'],
        pulumi.decodeNumber,
      ),
      locationFilters: pulumi.decodeOptionalInput(
        map['locationFilters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parallelDeployments: pulumi.decodeOptionalInput(
        map['parallelDeployments'],
        pulumi.decodeInt,
      ),
      policyAssignmentId: pulumi.decodeInput(
        map['policyAssignmentId'],
        pulumi.decodeString,
      ),
      policyDefinitionReferenceId: pulumi.decodeOptionalInput(
        map['policyDefinitionReferenceId'],
        pulumi.decodeString,
      ),
      resourceCount: pulumi.decodeOptionalInput(
        map['resourceCount'],
        pulumi.decodeInt,
      ),
      resourceDiscoveryMode: pulumi.decodeOptionalInput(
        map['resourceDiscoveryMode'],
        pulumi.decodeString,
      ),
      resourceGroupId: pulumi.decodeInput(
        map['resourceGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
