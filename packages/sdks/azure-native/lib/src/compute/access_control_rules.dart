// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_control_rules_identity.dart';
import 'access_control_rules_privilege.dart';
import 'access_control_rules_role.dart';
import 'access_control_rules_role_assignment.dart';

/// This is the Access Control Rules specification for an inVMAccessControlProfile version.
class const AccessControlRules({
  /// A list of identities.
  final pulumi.Input<List<AccessControlRulesIdentity>?>? identities,

  /// A list of privileges.
  final pulumi.Input<List<AccessControlRulesPrivilege>?>? privileges,

  /// A list of role assignments.
  final pulumi.Input<List<AccessControlRulesRoleAssignment>?>? roleAssignments,

  /// A list of roles.
  final pulumi.Input<List<AccessControlRulesRole>?>? roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identities':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessControlRulesIdentity>,
            List<Map<String, dynamic>>
          >(
            identities,
            (value) =>
                pulumi.Input.encodeList<
                  AccessControlRulesIdentity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privileges':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessControlRulesPrivilege>,
            List<Map<String, dynamic>>
          >(
            privileges,
            (value) =>
                pulumi.Input.encodeList<
                  AccessControlRulesPrivilege,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'roleAssignments':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessControlRulesRoleAssignment>,
            List<Map<String, dynamic>>
          >(
            roleAssignments,
            (value) =>
                pulumi.Input.encodeList<
                  AccessControlRulesRoleAssignment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'roles':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessControlRulesRole>,
            List<Map<String, dynamic>>
          >(
            roles,
            (value) =>
                pulumi.Input.encodeList<
                  AccessControlRulesRole,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identities: pulumi.decodeOptionalInput(
        map['identities'],
        (value) =>
            pulumi.decodeObjectList(value, AccessControlRulesIdentity.fromMap),
      ),
      privileges: pulumi.decodeOptionalInput(
        map['privileges'],
        (value) =>
            pulumi.decodeObjectList(value, AccessControlRulesPrivilege.fromMap),
      ),
      roleAssignments: pulumi.decodeOptionalInput(
        map['roleAssignments'],
        (value) => pulumi.decodeObjectList(
          value,
          AccessControlRulesRoleAssignment.fromMap,
        ),
      ),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) =>
            pulumi.decodeObjectList(value, AccessControlRulesRole.fromMap),
      ),
    );
  }
}
