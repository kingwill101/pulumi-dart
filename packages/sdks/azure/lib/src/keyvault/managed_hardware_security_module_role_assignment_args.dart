// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_keyvault_managed_hardware_security_module_role_assignment_managed_hardware_security_module_role_assignment_args_doc}
/// The set of arguments for ManagedHardwareSecurityModuleRoleAssignment.
/// {@endtemplate}
/// {@macro pulumi_keyvault_managed_hardware_security_module_role_assignment_managed_hardware_security_module_role_assignment_args_doc}
class const ManagedHardwareSecurityModuleRoleAssignmentArgs({
  /// The ID of a Managed Hardware Security Module resource. Changing this forces a new Managed Hardware Security Module to be created.
  required final pulumi.Input<String> managedHsmId,

  /// The name in GUID notation which should be used for this Managed Hardware Security Module Role Assignment. Changing this forces a new Managed Hardware Security Module to be created.
  final pulumi.Input<String?>? name,

  /// The principal ID to be assigned to this role. It can point to a user, service principal, or security group. Changing this forces a new Managed Hardware Security Module to be created.
  required final pulumi.Input<String> principalId,

  /// The resource ID of the role definition to assign. Changing this forces a new Managed Hardware Security Module to be created.
  required final pulumi.Input<String> roleDefinitionId,

  /// Specifies the scope to create the role assignment. Changing this forces a new Managed Hardware Security Module to be created.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedHsmId': managedHsmId,
      'name': ?name,
      'principalId': principalId,
      'roleDefinitionId': roleDefinitionId,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedHsmId: pulumi.decodeInput(
        map['managedHsmId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      roleDefinitionId: pulumi.decodeInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
