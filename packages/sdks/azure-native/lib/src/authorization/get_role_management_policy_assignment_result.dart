// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_assignment_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getRoleManagementPolicyAssignment.
class const GetRoleManagementPolicyAssignmentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The readonly computed rule applied to the policy.
  final List<dynamic>? effectiveRules,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Additional properties of scope, role definition and policy
  final PolicyAssignmentPropertiesResponse? policyAssignmentProperties,

  /// The policy id role management policy assignment.
  final String? policyId,

  /// The role definition of management policy assignment.
  final String? roleDefinitionId,

  /// The role management policy scope.
  final String? scope,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'effectiveRules': ?effectiveRules,
      'id': ?id,
      'name': ?name,
      'policyAssignmentProperties': ?policyAssignmentProperties?.toMap(),
      'policyId': ?policyId,
      'roleDefinitionId': ?roleDefinitionId,
      'scope': ?scope,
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
      effectiveRules: pulumi.decodeOptional(
        map['effectiveRules'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policyAssignmentProperties: pulumi.decodeNullableObject(
        map['policyAssignmentProperties'],
        PolicyAssignmentPropertiesResponse.fromMap,
      ),
      policyId: pulumi.decodeOptional(map['policyId'], pulumi.decodeString),
      roleDefinitionId: pulumi.decodeOptional(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
