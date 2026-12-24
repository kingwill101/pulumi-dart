import 'package:pulumi/pulumi.dart' as pulumi;

import 'role_management_policy_approval_rule.dart';
import 'role_management_policy_authentication_context_rule.dart';
import 'role_management_policy_enablement_rule.dart';
import 'role_management_policy_expiration_rule.dart';
import 'role_management_policy_notification_rule.dart';
import 'role_management_policy_pim_only_mode_rule.dart';

/// {@template pulumi_authorization_role_management_policy_args_doc}
/// The set of arguments for RoleManagementPolicy.
/// {@endtemplate}
/// {@macro pulumi_authorization_role_management_policy_args_doc}
class const RoleManagementPolicyArgs({
  /// The role management policy description.
  final pulumi.Input<String?>? description,

  /// The role management policy display name.
  final pulumi.Input<String?>? displayName,

  /// The role management policy is default policy.
  final pulumi.Input<bool?>? isOrganizationDefault,

  /// The name (guid) of the role management policy to get.
  final pulumi.Input<String?>? roleManagementPolicyName,

  /// The rule applied to the policy.
  final pulumi.Input<List<dynamic>?>? rules,

  /// The role management policy scope.
  required final pulumi.Input<String> scope,
}) {
  /// Typed view of [rules].
  pulumi.Output<List<RoleManagementPolicyArgsRulesUnion>?>? get rulesValue =>
      rules?.toOutput().apply<List<RoleManagementPolicyArgsRulesUnion>?>(
        (value) =>
            pulumi.decodeOptional<List<RoleManagementPolicyArgsRulesUnion>>(
              value,
              (items) => pulumi.decodeList<RoleManagementPolicyArgsRulesUnion>(
                items,
                RoleManagementPolicyArgsRulesUnion.fromValue,
              ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'isOrganizationDefault': ?isOrganizationDefault,
      'roleManagementPolicyName': ?roleManagementPolicyName,
      'rules': ?rules,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      isOrganizationDefault: pulumi.decodeOptionalInput(
        map['isOrganizationDefault'],
        pulumi.decodeBool,
      ),
      roleManagementPolicyName: pulumi.decodeOptionalInput(
        map['roleManagementPolicyName'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'ruleType' wire property.
sealed class RoleManagementPolicyArgsRulesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RoleManagementPolicyArgsRulesUnion item => item,
    RoleManagementPolicyApprovalRule item =>
      RoleManagementPolicyArgsRulesUnionAsRoleManagementPolicyApprovalRule(
        item,
      ),
    RoleManagementPolicyAuthenticationContextRule item =>
      RoleManagementPolicyArgsRulesUnionAsRoleManagementPolicyAuthenticationContextRule(
        item,
      ),
    RoleManagementPolicyEnablementRule item =>
      RoleManagementPolicyArgsRulesUnionAsRoleManagementPolicyEnablementRule(
        item,
      ),
    RoleManagementPolicyExpirationRule item =>
      RoleManagementPolicyArgsRulesUnionAsRoleManagementPolicyExpirationRule(
        item,
      ),
    RoleManagementPolicyNotificationRule item =>
      RoleManagementPolicyArgsRulesUnionAsRoleManagementPolicyNotificationRule(
        item,
      ),
    RoleManagementPolicyPimOnlyModeRule item =>
      RoleManagementPolicyArgsRulesUnionAsRoleManagementPolicyPimOnlyModeRule(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      RoleManagementPolicyArgsRulesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RoleManagementPolicyArgsRulesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['ruleType']) {
    'RoleManagementPolicyApprovalRule' =>
      RoleManagementPolicyArgsRulesUnionAsRoleManagementPolicyApprovalRule(
        RoleManagementPolicyApprovalRule.fromMap(map),
      ),
    'RoleManagementPolicyAuthenticationContextRule' =>
      RoleManagementPolicyArgsRulesUnionAsRoleManagementPolicyAuthenticationContextRule(
        RoleManagementPolicyAuthenticationContextRule.fromMap(map),
      ),
    'RoleManagementPolicyEnablementRule' =>
      RoleManagementPolicyArgsRulesUnionAsRoleManagementPolicyEnablementRule(
        RoleManagementPolicyEnablementRule.fromMap(map),
      ),
    'RoleManagementPolicyExpirationRule' =>
      RoleManagementPolicyArgsRulesUnionAsRoleManagementPolicyExpirationRule(
        RoleManagementPolicyExpirationRule.fromMap(map),
      ),
    'RoleManagementPolicyNotificationRule' =>
      RoleManagementPolicyArgsRulesUnionAsRoleManagementPolicyNotificationRule(
        RoleManagementPolicyNotificationRule.fromMap(map),
      ),
    'RoleManagementPolicyPimOnlyModeRule' =>
      RoleManagementPolicyArgsRulesUnionAsRoleManagementPolicyPimOnlyModeRule(
        RoleManagementPolicyPimOnlyModeRule.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RoleManagementPolicyArgsRulesUnion discriminator',
    ),
  };
}

final class const RoleManagementPolicyArgsRulesUnionAsRoleManagementPolicyApprovalRule(
  final RoleManagementPolicyApprovalRule value,
) extends RoleManagementPolicyArgsRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyApprovalRule',
    ...value.toMap(),
  };
}

final class const RoleManagementPolicyArgsRulesUnionAsRoleManagementPolicyAuthenticationContextRule(
  final RoleManagementPolicyAuthenticationContextRule value,
) extends RoleManagementPolicyArgsRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyAuthenticationContextRule',
    ...value.toMap(),
  };
}

final class const RoleManagementPolicyArgsRulesUnionAsRoleManagementPolicyEnablementRule(
  final RoleManagementPolicyEnablementRule value,
) extends RoleManagementPolicyArgsRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyEnablementRule',
    ...value.toMap(),
  };
}

final class const RoleManagementPolicyArgsRulesUnionAsRoleManagementPolicyExpirationRule(
  final RoleManagementPolicyExpirationRule value,
) extends RoleManagementPolicyArgsRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyExpirationRule',
    ...value.toMap(),
  };
}

final class const RoleManagementPolicyArgsRulesUnionAsRoleManagementPolicyNotificationRule(
  final RoleManagementPolicyNotificationRule value,
) extends RoleManagementPolicyArgsRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyNotificationRule',
    ...value.toMap(),
  };
}

final class const RoleManagementPolicyArgsRulesUnionAsRoleManagementPolicyPimOnlyModeRule(
  final RoleManagementPolicyPimOnlyModeRule value,
) extends RoleManagementPolicyArgsRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'RoleManagementPolicyPimOnlyModeRule',
    ...value.toMap(),
  };
}
