// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'remediation_deployment_summary_response.dart';
import 'remediation_filters_response.dart';
import 'remediation_properties_failure_threshold_response.dart';
import 'system_data_response.dart';

/// Result data returned by getRemediationAtManagementGroup.
class const GetRemediationAtManagementGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The remediation correlation Id. Can be used to find events related to the remediation in the activity log.
  final String? correlationId,

  /// The time at which the remediation was created.
  final String? createdOn,

  /// The deployment status summary for all deployments created by the remediation.
  final RemediationDeploymentSummaryResponse? deploymentStatus,

  /// The remediation failure threshold settings
  final RemediationPropertiesFailureThresholdResponse? failureThreshold,

  /// The filters that will be applied to determine which resources to remediate.
  final RemediationFiltersResponse? filters,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The time at which the remediation was last updated.
  final String? lastUpdatedOn,

  /// The name of the resource
  final String? name,

  /// Determines how many resources to remediate at any given time. Can be used to increase or reduce the pace of the remediation. If not provided, the default parallel deployments value is used.
  final int? parallelDeployments,

  /// The resource ID of the policy assignment that should be remediated.
  final String? policyAssignmentId,

  /// The policy definition reference ID of the individual definition that should be remediated. Required when the policy assignment being remediated assigns a policy set definition.
  final String? policyDefinitionReferenceId,

  /// The status of the remediation. This refers to the entire remediation task, not individual deployments. Allowed values are Evaluating, Canceled, Cancelling, Failed, Complete, or Succeeded.
  final String? provisioningState,

  /// Determines the max number of resources that can be remediated by the remediation job. If not provided, the default resource count is used.
  final int? resourceCount,

  /// The way resources to remediate are discovered. Defaults to ExistingNonCompliant if not specified.
  final String? resourceDiscoveryMode,

  /// The remediation status message. Provides additional details regarding the state of the remediation.
  final String? statusMessage,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'correlationId': ?correlationId,
      'createdOn': ?createdOn,
      'deploymentStatus': ?deploymentStatus?.toMap(),
      'failureThreshold': ?failureThreshold?.toMap(),
      'filters': ?filters?.toMap(),
      'id': ?id,
      'lastUpdatedOn': ?lastUpdatedOn,
      'name': ?name,
      'parallelDeployments': ?parallelDeployments,
      'policyAssignmentId': ?policyAssignmentId,
      'policyDefinitionReferenceId': ?policyDefinitionReferenceId,
      'provisioningState': ?provisioningState,
      'resourceCount': ?resourceCount,
      'resourceDiscoveryMode': ?resourceDiscoveryMode,
      'statusMessage': ?statusMessage,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      correlationId: pulumi.decodeOptional(
        map['correlationId'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      deploymentStatus: pulumi.decodeNullableObject(
        map['deploymentStatus'],
        RemediationDeploymentSummaryResponse.fromMap,
      ),
      failureThreshold: pulumi.decodeNullableObject(
        map['failureThreshold'],
        RemediationPropertiesFailureThresholdResponse.fromMap,
      ),
      filters: pulumi.decodeNullableObject(
        map['filters'],
        RemediationFiltersResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastUpdatedOn: pulumi.decodeOptional(
        map['lastUpdatedOn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parallelDeployments: pulumi.decodeOptional(
        map['parallelDeployments'],
        pulumi.decodeInt,
      ),
      policyAssignmentId: pulumi.decodeOptional(
        map['policyAssignmentId'],
        pulumi.decodeString,
      ),
      policyDefinitionReferenceId: pulumi.decodeOptional(
        map['policyDefinitionReferenceId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceCount: pulumi.decodeOptional(
        map['resourceCount'],
        pulumi.decodeInt,
      ),
      resourceDiscoveryMode: pulumi.decodeOptional(
        map['resourceDiscoveryMode'],
        pulumi.decodeString,
      ),
      statusMessage: pulumi.decodeOptional(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
