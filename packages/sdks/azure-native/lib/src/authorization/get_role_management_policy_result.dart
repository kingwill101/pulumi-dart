import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_properties_response.dart';
import 'principal_response.dart';
import 'role_management_policy_approval_rule_response.dart';
import 'role_management_policy_authentication_context_rule_response.dart';
import 'role_management_policy_enablement_rule_response.dart';
import 'role_management_policy_expiration_rule_response.dart';
import 'role_management_policy_notification_rule_response.dart';
import 'role_management_policy_pim_only_mode_rule_response.dart';
import 'system_data_response.dart';

/// Result data returned by getRoleManagementPolicy.
class const GetRoleManagementPolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The role management policy description.
  final String? description,

  /// The role management policy display name.
  final String? displayName,

  /// The readonly computed rule applied to the policy.
  final List<dynamic>? effectiveRules,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The role management policy is default policy.
  final bool? isOrganizationDefault,

  /// The name of the entity last modified it
  final PrincipalResponse? lastModifiedBy,

  /// The last modified date time.
  final String? lastModifiedDateTime,

  /// The name of the resource
  final String? name,

  /// Additional properties of scope
  final PolicyPropertiesResponse? policyProperties,

  /// The rule applied to the policy.
  final List<dynamic>? rules,

  /// The role management policy scope.
  final String? scope,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [effectiveRules].
  List<GetRoleManagementPolicyResultEffectiveRulesUnion>?
  get effectiveRulesValue => pulumi
      .decodeOptional<List<GetRoleManagementPolicyResultEffectiveRulesUnion>>(
        effectiveRules,
        (items) =>
            pulumi.decodeList<GetRoleManagementPolicyResultEffectiveRulesUnion>(
              items,
              GetRoleManagementPolicyResultEffectiveRulesUnion.fromValue,
            ),
      );

  /// Typed view of [rules].
  List<GetRoleManagementPolicyResultRulesUnion>? get rulesValue =>
      pulumi.decodeOptional<List<GetRoleManagementPolicyResultRulesUnion>>(
        rules,
        (items) => pulumi.decodeList<GetRoleManagementPolicyResultRulesUnion>(
          items,
          GetRoleManagementPolicyResultRulesUnion.fromValue,
        ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'displayName': ?displayName,
      'effectiveRules': ?effectiveRules,
      'id': ?id,
      'isOrganizationDefault': ?isOrganizationDefault,
      'lastModifiedBy': ?lastModifiedBy?.toMap(),
      'lastModifiedDateTime': ?lastModifiedDateTime,
      'name': ?name,
      'policyProperties': ?policyProperties?.toMap(),
      'rules': ?rules,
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
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      effectiveRules: pulumi.decodeOptional(
        map['effectiveRules'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isOrganizationDefault: pulumi.decodeOptional(
        map['isOrganizationDefault'],
        pulumi.decodeBool,
      ),
      lastModifiedBy: pulumi.decodeNullableObject(
        map['lastModifiedBy'],
        PrincipalResponse.fromMap,
      ),
      lastModifiedDateTime: pulumi.decodeOptional(
        map['lastModifiedDateTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policyProperties: pulumi.decodeNullableObject(
        map['policyProperties'],
        PolicyPropertiesResponse.fromMap,
      ),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) => pulumi.decodeList(value, (value) => value),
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
sealed class GetRoleManagementPolicyResultEffectiveRulesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetRoleManagementPolicyResultEffectiveRulesUnion item => item,
    RoleManagementPolicyApprovalRuleResponse item =>
      GetRoleManagementPolicyResultEffectiveRulesUnionAsRoleManagementPolicyApprovalRuleResponse(
        item,
      ),
    RoleManagementPolicyAuthenticationContextRuleResponse item =>
      GetRoleManagementPolicyResultEffectiveRulesUnionAsRoleManagementPolicyAuthenticationContextRuleResponse(
        item,
      ),
    RoleManagementPolicyEnablementRuleResponse item =>
      GetRoleManagementPolicyResultEffectiveRulesUnionAsRoleManagementPolicyEnablementRuleResponse(
        item,
      ),
    RoleManagementPolicyExpirationRuleResponse item =>
      GetRoleManagementPolicyResultEffectiveRulesUnionAsRoleManagementPolicyExpirationRuleResponse(
        item,
      ),
    RoleManagementPolicyNotificationRuleResponse item =>
      GetRoleManagementPolicyResultEffectiveRulesUnionAsRoleManagementPolicyNotificationRuleResponse(
        item,
      ),
    RoleManagementPolicyPimOnlyModeRuleResponse item =>
      GetRoleManagementPolicyResultEffectiveRulesUnionAsRoleManagementPolicyPimOnlyModeRuleResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetRoleManagementPolicyResultEffectiveRulesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetRoleManagementPolicyResultEffectiveRulesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['ruleType']) {
    'RoleManagementPolicyApprovalRule' =>
      GetRoleManagementPolicyResultEffectiveRulesUnionAsRoleManagementPolicyApprovalRuleResponse(
        RoleManagementPolicyApprovalRuleResponse.fromMap(map),
      ),
    'RoleManagementPolicyAuthenticationContextRule' =>
      GetRoleManagementPolicyResultEffectiveRulesUnionAsRoleManagementPolicyAuthenticationContextRuleResponse(
        RoleManagementPolicyAuthenticationContextRuleResponse.fromMap(map),
      ),
    'RoleManagementPolicyEnablementRule' =>
      GetRoleManagementPolicyResultEffectiveRulesUnionAsRoleManagementPolicyEnablementRuleResponse(
        RoleManagementPolicyEnablementRuleResponse.fromMap(map),
      ),
    'RoleManagementPolicyExpirationRule' =>
      GetRoleManagementPolicyResultEffectiveRulesUnionAsRoleManagementPolicyExpirationRuleResponse(
        RoleManagementPolicyExpirationRuleResponse.fromMap(map),
      ),
    'RoleManagementPolicyNotificationRule' =>
      GetRoleManagementPolicyResultEffectiveRulesUnionAsRoleManagementPolicyNotificationRuleResponse(
        RoleManagementPolicyNotificationRuleResponse.fromMap(map),
      ),
    'RoleManagementPolicyPimOnlyModeRule' =>
      GetRoleManagementPolicyResultEffectiveRulesUnionAsRoleManagementPolicyPimOnlyModeRuleResponse(
        RoleManagementPolicyPimOnlyModeRuleResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetRoleManagementPolicyResultEffectiveRulesUnion discriminator',
    ),
  };
}

final class const GetRoleManagementPolicyResultEffectiveRulesUnionAsRoleManagementPolicyApprovalRuleResponse(
  final RoleManagementPolicyApprovalRuleResponse value,
) extends GetRoleManagementPolicyResultEffectiveRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyApprovalRule',
    ...value.toMap(),
  };
}

final class const GetRoleManagementPolicyResultEffectiveRulesUnionAsRoleManagementPolicyAuthenticationContextRuleResponse(
  final RoleManagementPolicyAuthenticationContextRuleResponse value,
) extends GetRoleManagementPolicyResultEffectiveRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyAuthenticationContextRule',
    ...value.toMap(),
  };
}

final class const GetRoleManagementPolicyResultEffectiveRulesUnionAsRoleManagementPolicyEnablementRuleResponse(
  final RoleManagementPolicyEnablementRuleResponse value,
) extends GetRoleManagementPolicyResultEffectiveRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyEnablementRule',
    ...value.toMap(),
  };
}

final class const GetRoleManagementPolicyResultEffectiveRulesUnionAsRoleManagementPolicyExpirationRuleResponse(
  final RoleManagementPolicyExpirationRuleResponse value,
) extends GetRoleManagementPolicyResultEffectiveRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyExpirationRule',
    ...value.toMap(),
  };
}

final class const GetRoleManagementPolicyResultEffectiveRulesUnionAsRoleManagementPolicyNotificationRuleResponse(
  final RoleManagementPolicyNotificationRuleResponse value,
) extends GetRoleManagementPolicyResultEffectiveRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyNotificationRule',
    ...value.toMap(),
  };
}

final class const GetRoleManagementPolicyResultEffectiveRulesUnionAsRoleManagementPolicyPimOnlyModeRuleResponse(
  final RoleManagementPolicyPimOnlyModeRuleResponse value,
) extends GetRoleManagementPolicyResultEffectiveRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyPimOnlyModeRule',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'ruleType' wire property.
sealed class GetRoleManagementPolicyResultRulesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetRoleManagementPolicyResultRulesUnion item => item,
    RoleManagementPolicyApprovalRuleResponse item =>
      GetRoleManagementPolicyResultRulesUnionAsRoleManagementPolicyApprovalRuleResponse(
        item,
      ),
    RoleManagementPolicyAuthenticationContextRuleResponse item =>
      GetRoleManagementPolicyResultRulesUnionAsRoleManagementPolicyAuthenticationContextRuleResponse(
        item,
      ),
    RoleManagementPolicyEnablementRuleResponse item =>
      GetRoleManagementPolicyResultRulesUnionAsRoleManagementPolicyEnablementRuleResponse(
        item,
      ),
    RoleManagementPolicyExpirationRuleResponse item =>
      GetRoleManagementPolicyResultRulesUnionAsRoleManagementPolicyExpirationRuleResponse(
        item,
      ),
    RoleManagementPolicyNotificationRuleResponse item =>
      GetRoleManagementPolicyResultRulesUnionAsRoleManagementPolicyNotificationRuleResponse(
        item,
      ),
    RoleManagementPolicyPimOnlyModeRuleResponse item =>
      GetRoleManagementPolicyResultRulesUnionAsRoleManagementPolicyPimOnlyModeRuleResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetRoleManagementPolicyResultRulesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetRoleManagementPolicyResultRulesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['ruleType']) {
    'RoleManagementPolicyApprovalRule' =>
      GetRoleManagementPolicyResultRulesUnionAsRoleManagementPolicyApprovalRuleResponse(
        RoleManagementPolicyApprovalRuleResponse.fromMap(map),
      ),
    'RoleManagementPolicyAuthenticationContextRule' =>
      GetRoleManagementPolicyResultRulesUnionAsRoleManagementPolicyAuthenticationContextRuleResponse(
        RoleManagementPolicyAuthenticationContextRuleResponse.fromMap(map),
      ),
    'RoleManagementPolicyEnablementRule' =>
      GetRoleManagementPolicyResultRulesUnionAsRoleManagementPolicyEnablementRuleResponse(
        RoleManagementPolicyEnablementRuleResponse.fromMap(map),
      ),
    'RoleManagementPolicyExpirationRule' =>
      GetRoleManagementPolicyResultRulesUnionAsRoleManagementPolicyExpirationRuleResponse(
        RoleManagementPolicyExpirationRuleResponse.fromMap(map),
      ),
    'RoleManagementPolicyNotificationRule' =>
      GetRoleManagementPolicyResultRulesUnionAsRoleManagementPolicyNotificationRuleResponse(
        RoleManagementPolicyNotificationRuleResponse.fromMap(map),
      ),
    'RoleManagementPolicyPimOnlyModeRule' =>
      GetRoleManagementPolicyResultRulesUnionAsRoleManagementPolicyPimOnlyModeRuleResponse(
        RoleManagementPolicyPimOnlyModeRuleResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetRoleManagementPolicyResultRulesUnion discriminator',
    ),
  };
}

final class const GetRoleManagementPolicyResultRulesUnionAsRoleManagementPolicyApprovalRuleResponse(
  final RoleManagementPolicyApprovalRuleResponse value,
) extends GetRoleManagementPolicyResultRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyApprovalRule',
    ...value.toMap(),
  };
}

final class const GetRoleManagementPolicyResultRulesUnionAsRoleManagementPolicyAuthenticationContextRuleResponse(
  final RoleManagementPolicyAuthenticationContextRuleResponse value,
) extends GetRoleManagementPolicyResultRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyAuthenticationContextRule',
    ...value.toMap(),
  };
}

final class const GetRoleManagementPolicyResultRulesUnionAsRoleManagementPolicyEnablementRuleResponse(
  final RoleManagementPolicyEnablementRuleResponse value,
) extends GetRoleManagementPolicyResultRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyEnablementRule',
    ...value.toMap(),
  };
}

final class const GetRoleManagementPolicyResultRulesUnionAsRoleManagementPolicyExpirationRuleResponse(
  final RoleManagementPolicyExpirationRuleResponse value,
) extends GetRoleManagementPolicyResultRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyExpirationRule',
    ...value.toMap(),
  };
}

final class const GetRoleManagementPolicyResultRulesUnionAsRoleManagementPolicyNotificationRuleResponse(
  final RoleManagementPolicyNotificationRuleResponse value,
) extends GetRoleManagementPolicyResultRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyNotificationRule',
    ...value.toMap(),
  };
}

final class const GetRoleManagementPolicyResultRulesUnionAsRoleManagementPolicyPimOnlyModeRuleResponse(
  final RoleManagementPolicyPimOnlyModeRuleResponse value,
) extends GetRoleManagementPolicyResultRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyPimOnlyModeRule',
    ...value.toMap(),
  };
}
