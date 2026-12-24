// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rbac_organization_scope.dart';
import 'role_account_rule.dart';
import 'role_environment_rule.dart';
import 'role_stack_rule.dart';

/// {@template pulumi_index_build_role_permissions_args_doc}
/// Arguments for buildRolePermissions.
/// {@endtemplate}
/// {@macro pulumi_index_build_role_permissions_args_doc}
class const BuildRolePermissionsArgs({
  /// Grants on cloud accounts (`InsightsAccount`).
  final pulumi.Input<List<RoleAccountRule>?>? accountRules,

  /// Output of the other permission helpers to include in the role.
  final pulumi.Input<List<Map<String, dynamic>>?>? additionalEntries,

  /// Grants on ESC environments.
  final pulumi.Input<List<RoleEnvironmentRule>?>? environmentRules,

  /// Organization-level scopes to grant (e.g. `team:read`).
  final pulumi.Input<List<RbacOrganizationScope>?>? organizationScopes,

  /// Grants on stacks.
  final pulumi.Input<List<RoleStackRule>?>? stackRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<RoleAccountRule>,
            List<Map<String, dynamic>>
          >(
            accountRules,
            (value) =>
                pulumi.Input.encodeList<RoleAccountRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'additionalEntries': ?additionalEntries,
      'environmentRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<RoleEnvironmentRule>,
            List<Map<String, dynamic>>
          >(
            environmentRules,
            (value) =>
                pulumi.Input.encodeList<
                  RoleEnvironmentRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'organizationScopes':
          ?pulumi.Input.mapOptionalInputValue<
            List<RbacOrganizationScope>,
            List<String>
          >(
            organizationScopes,
            (value) => pulumi.Input.encodeList<RbacOrganizationScope, String>(
              value,
              (value) => value.wireValue,
            ),
          ),
      'stackRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<RoleStackRule>,
            List<Map<String, dynamic>>
          >(
            stackRules,
            (value) =>
                pulumi.Input.encodeList<RoleStackRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountRules: pulumi.decodeOptionalInput(
        map['accountRules'],
        (value) => pulumi.decodeObjectList(value, RoleAccountRule.fromMap),
      ),
      additionalEntries: pulumi.decodeOptionalInput(
        map['additionalEntries'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, (value) => value),
        ),
      ),
      environmentRules: pulumi.decodeOptionalInput(
        map['environmentRules'],
        (value) => pulumi.decodeObjectList(value, RoleEnvironmentRule.fromMap),
      ),
      organizationScopes: pulumi.decodeOptionalInput(
        map['organizationScopes'],
        (value) =>
            pulumi.decodeEnumList(value, RbacOrganizationScope.fromValue),
      ),
      stackRules: pulumi.decodeOptionalInput(
        map['stackRules'],
        (value) => pulumi.decodeObjectList(value, RoleStackRule.fromMap),
      ),
    );
  }
}
