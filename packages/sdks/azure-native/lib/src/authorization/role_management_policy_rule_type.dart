import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of rule
enum RoleManagementPolicyRuleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  roleManagementPolicyApprovalRule("RoleManagementPolicyApprovalRule"),
  roleManagementPolicyAuthenticationContextRule(
    "RoleManagementPolicyAuthenticationContextRule",
  ),
  roleManagementPolicyEnablementRule("RoleManagementPolicyEnablementRule"),
  roleManagementPolicyExpirationRule("RoleManagementPolicyExpirationRule"),
  roleManagementPolicyNotificationRule("RoleManagementPolicyNotificationRule"),
  roleManagementPolicyPimOnlyModeRule("RoleManagementPolicyPimOnlyModeRule");

  static RoleManagementPolicyRuleType fromValue(
    String value,
  ) => switch (value) {
    "RoleManagementPolicyApprovalRule" => .roleManagementPolicyApprovalRule,
    "RoleManagementPolicyAuthenticationContextRule" =>
      .roleManagementPolicyAuthenticationContextRule,
    "RoleManagementPolicyEnablementRule" => .roleManagementPolicyEnablementRule,
    "RoleManagementPolicyExpirationRule" => .roleManagementPolicyExpirationRule,
    "RoleManagementPolicyNotificationRule" =>
      .roleManagementPolicyNotificationRule,
    "RoleManagementPolicyPimOnlyModeRule" =>
      .roleManagementPolicyPimOnlyModeRule,
    _ => throw ArgumentError(
      'Unknown RoleManagementPolicyRuleType value: $value',
    ),
  };
}
