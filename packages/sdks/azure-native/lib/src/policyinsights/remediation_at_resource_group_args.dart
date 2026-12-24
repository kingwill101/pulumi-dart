// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'remediation_filters.dart';
import 'remediation_properties_failure_threshold.dart';

/// {@template pulumi_policyinsights_remediation_at_resource_group_args_doc}
/// The set of arguments for RemediationAtResourceGroup.
/// {@endtemplate}
/// {@macro pulumi_policyinsights_remediation_at_resource_group_args_doc}
class const RemediationAtResourceGroupArgs({
  /// The remediation failure threshold settings
  final pulumi.Input<RemediationPropertiesFailureThreshold?>? failureThreshold,

  /// The filters that will be applied to determine which resources to remediate.
  final pulumi.Input<RemediationFilters?>? filters,

  /// Determines how many resources to remediate at any given time. Can be used to increase or reduce the pace of the remediation. If not provided, the default parallel deployments value is used.
  final pulumi.Input<int?>? parallelDeployments,

  /// The resource ID of the policy assignment that should be remediated.
  final pulumi.Input<String?>? policyAssignmentId,

  /// The policy definition reference ID of the individual definition that should be remediated. Required when the policy assignment being remediated assigns a policy set definition.
  final pulumi.Input<String?>? policyDefinitionReferenceId,

  /// The name of the remediation.
  final pulumi.Input<String?>? remediationName,

  /// Determines the max number of resources that can be remediated by the remediation job. If not provided, the default resource count is used.
  final pulumi.Input<int?>? resourceCount,

  /// The way resources to remediate are discovered. Defaults to ExistingNonCompliant if not specified.
  final pulumi.Input<dynamic>? resourceDiscoveryMode,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureThreshold':
          ?pulumi.Input.mapOptionalInputValue<
            RemediationPropertiesFailureThreshold,
            Map<String, dynamic>
          >(failureThreshold, (value) => value.toMap()),
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            RemediationFilters,
            Map<String, dynamic>
          >(filters, (value) => value.toMap()),
      'parallelDeployments': ?parallelDeployments,
      'policyAssignmentId': ?policyAssignmentId,
      'policyDefinitionReferenceId': ?policyDefinitionReferenceId,
      'remediationName': ?remediationName,
      'resourceCount': ?resourceCount,
      'resourceDiscoveryMode': ?resourceDiscoveryMode,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureThreshold: pulumi.decodeOptionalObjectInput(
        map['failureThreshold'],
        RemediationPropertiesFailureThreshold.fromMap,
      ),
      filters: pulumi.decodeOptionalObjectInput(
        map['filters'],
        RemediationFilters.fromMap,
      ),
      parallelDeployments: pulumi.decodeOptionalInput(
        map['parallelDeployments'],
        pulumi.decodeInt,
      ),
      policyAssignmentId: pulumi.decodeOptionalInput(
        map['policyAssignmentId'],
        pulumi.decodeString,
      ),
      policyDefinitionReferenceId: pulumi.decodeOptionalInput(
        map['policyDefinitionReferenceId'],
        pulumi.decodeString,
      ),
      remediationName: pulumi.decodeOptionalInput(
        map['remediationName'],
        pulumi.decodeString,
      ),
      resourceCount: pulumi.decodeOptionalInput(
        map['resourceCount'],
        pulumi.decodeInt,
      ),
      resourceDiscoveryMode: pulumi.decodeOptionalInput(
        map['resourceDiscoveryMode'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
