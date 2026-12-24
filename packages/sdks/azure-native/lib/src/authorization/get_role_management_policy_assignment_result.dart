import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_assignment_properties_response.dart';
import 'role_management_policy_approval_rule_response.dart';
import 'role_management_policy_authentication_context_rule_response.dart';
import 'role_management_policy_enablement_rule_response.dart';
import 'role_management_policy_expiration_rule_response.dart';
import 'role_management_policy_notification_rule_response.dart';
import 'role_management_policy_pim_only_mode_rule_response.dart';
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
  /// Typed view of [effectiveRules].
  List<GetRoleManagementPolicyAssignmentResultEffectiveRulesUnion>?
  get effectiveRulesValue =>
      pulumi.decodeOptional<
        List<GetRoleManagementPolicyAssignmentResultEffectiveRulesUnion>
      >(
        effectiveRules,
        (items) =>
            pulumi.decodeList<
              GetRoleManagementPolicyAssignmentResultEffectiveRulesUnion
            >(
              items,
              GetRoleManagementPolicyAssignmentResultEffectiveRulesUnion
                  .fromValue,
            ),
      );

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

/// Typed variants selected by the 'ruleType' wire property.
sealed class GetRoleManagementPolicyAssignmentResultEffectiveRulesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetRoleManagementPolicyAssignmentResultEffectiveRulesUnion item => item,
    RoleManagementPolicyApprovalRuleResponse item =>
      GetRoleManagementPolicyAssignmentResultEffectiveRulesUnionAsRoleManagementPolicyApprovalRuleResponse(
        item,
      ),
    RoleManagementPolicyAuthenticationContextRuleResponse item =>
      GetRoleManagementPolicyAssignmentResultEffectiveRulesUnionAsRoleManagementPolicyAuthenticationContextRuleResponse(
        item,
      ),
    RoleManagementPolicyEnablementRuleResponse item =>
      GetRoleManagementPolicyAssignmentResultEffectiveRulesUnionAsRoleManagementPolicyEnablementRuleResponse(
        item,
      ),
    RoleManagementPolicyExpirationRuleResponse item =>
      GetRoleManagementPolicyAssignmentResultEffectiveRulesUnionAsRoleManagementPolicyExpirationRuleResponse(
        item,
      ),
    RoleManagementPolicyNotificationRuleResponse item =>
      GetRoleManagementPolicyAssignmentResultEffectiveRulesUnionAsRoleManagementPolicyNotificationRuleResponse(
        item,
      ),
    RoleManagementPolicyPimOnlyModeRuleResponse item =>
      GetRoleManagementPolicyAssignmentResultEffectiveRulesUnionAsRoleManagementPolicyPimOnlyModeRuleResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetRoleManagementPolicyAssignmentResultEffectiveRulesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetRoleManagementPolicyAssignmentResultEffectiveRulesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['ruleType']) {
    'RoleManagementPolicyApprovalRule' =>
      GetRoleManagementPolicyAssignmentResultEffectiveRulesUnionAsRoleManagementPolicyApprovalRuleResponse(
        RoleManagementPolicyApprovalRuleResponse.fromMap(map),
      ),
    'RoleManagementPolicyAuthenticationContextRule' =>
      GetRoleManagementPolicyAssignmentResultEffectiveRulesUnionAsRoleManagementPolicyAuthenticationContextRuleResponse(
        RoleManagementPolicyAuthenticationContextRuleResponse.fromMap(map),
      ),
    'RoleManagementPolicyEnablementRule' =>
      GetRoleManagementPolicyAssignmentResultEffectiveRulesUnionAsRoleManagementPolicyEnablementRuleResponse(
        RoleManagementPolicyEnablementRuleResponse.fromMap(map),
      ),
    'RoleManagementPolicyExpirationRule' =>
      GetRoleManagementPolicyAssignmentResultEffectiveRulesUnionAsRoleManagementPolicyExpirationRuleResponse(
        RoleManagementPolicyExpirationRuleResponse.fromMap(map),
      ),
    'RoleManagementPolicyNotificationRule' =>
      GetRoleManagementPolicyAssignmentResultEffectiveRulesUnionAsRoleManagementPolicyNotificationRuleResponse(
        RoleManagementPolicyNotificationRuleResponse.fromMap(map),
      ),
    'RoleManagementPolicyPimOnlyModeRule' =>
      GetRoleManagementPolicyAssignmentResultEffectiveRulesUnionAsRoleManagementPolicyPimOnlyModeRuleResponse(
        RoleManagementPolicyPimOnlyModeRuleResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetRoleManagementPolicyAssignmentResultEffectiveRulesUnion discriminator',
    ),
  };
}

final class const GetRoleManagementPolicyAssignmentResultEffectiveRulesUnionAsRoleManagementPolicyApprovalRuleResponse(
  final RoleManagementPolicyApprovalRuleResponse value,
) extends GetRoleManagementPolicyAssignmentResultEffectiveRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyApprovalRule',
    ...value.toMap(),
  };
}

final class const GetRoleManagementPolicyAssignmentResultEffectiveRulesUnionAsRoleManagementPolicyAuthenticationContextRuleResponse(
  final RoleManagementPolicyAuthenticationContextRuleResponse value,
) extends GetRoleManagementPolicyAssignmentResultEffectiveRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyAuthenticationContextRule',
    ...value.toMap(),
  };
}

final class const GetRoleManagementPolicyAssignmentResultEffectiveRulesUnionAsRoleManagementPolicyEnablementRuleResponse(
  final RoleManagementPolicyEnablementRuleResponse value,
) extends GetRoleManagementPolicyAssignmentResultEffectiveRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyEnablementRule',
    ...value.toMap(),
  };
}

final class const GetRoleManagementPolicyAssignmentResultEffectiveRulesUnionAsRoleManagementPolicyExpirationRuleResponse(
  final RoleManagementPolicyExpirationRuleResponse value,
) extends GetRoleManagementPolicyAssignmentResultEffectiveRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyExpirationRule',
    ...value.toMap(),
  };
}

final class const GetRoleManagementPolicyAssignmentResultEffectiveRulesUnionAsRoleManagementPolicyNotificationRuleResponse(
  final RoleManagementPolicyNotificationRuleResponse value,
) extends GetRoleManagementPolicyAssignmentResultEffectiveRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyNotificationRule',
    ...value.toMap(),
  };
}

final class const GetRoleManagementPolicyAssignmentResultEffectiveRulesUnionAsRoleManagementPolicyPimOnlyModeRuleResponse(
  final RoleManagementPolicyPimOnlyModeRuleResponse value,
) extends GetRoleManagementPolicyAssignmentResultEffectiveRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyPimOnlyModeRule',
    ...value.toMap(),
  };
}
