// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_hardware_security_module_role_definition_permission.dart';

/// Input properties used for looking up and filtering ManagedHardwareSecurityModuleRoleDefinition resources.
class const ManagedHardwareSecurityModuleRoleDefinitionState({
  /// Specifies a text description about this Key Vault Managed Hardware Security Module Role Definition.
  final pulumi.Input<String?>? description,

  /// The ID of the Key Vault Managed Hardware Security Module. Changing this forces a new Key Vault Managed Hardware Security Module Role Definition to be created.
  final pulumi.Input<String?>? managedHsmId,

  /// The name in UUID notation of this Key Vault Managed Hardware Security Module Role Definition. Changing this forces a new Key Vault Managed Hardware Security Module Role Definition to be created.
  final pulumi.Input<String?>? name,

  /// One or more `permission` blocks as defined below.
  final pulumi.Input<
    List<ManagedHardwareSecurityModuleRoleDefinitionPermission>?
  >?
  permissions,

  /// The ID of the role definition resource without Key Vault base URL.
  final pulumi.Input<String?>? resourceManagerId,

  /// Specify a display name for this Key Vault Managed Hardware Security Module Role Definition.
  final pulumi.Input<String?>? roleName,

  /// The type of the role definition. Possible values are `AKVBuiltInRole` and `CustomRole`.
  final pulumi.Input<String?>? roleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'managedHsmId': ?managedHsmId,
      'name': ?name,
      'permissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedHardwareSecurityModuleRoleDefinitionPermission>,
            List<Map<String, dynamic>>
          >(
            permissions,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedHardwareSecurityModuleRoleDefinitionPermission,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceManagerId': ?resourceManagerId,
      'roleName': ?roleName,
      'roleType': ?roleType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      managedHsmId: pulumi.decodeOptionalInput(
        map['managedHsmId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedHardwareSecurityModuleRoleDefinitionPermission.fromMap,
        ),
      ),
      resourceManagerId: pulumi.decodeOptionalInput(
        map['resourceManagerId'],
        pulumi.decodeString,
      ),
      roleName: pulumi.decodeOptionalInput(
        map['roleName'],
        pulumi.decodeString,
      ),
      roleType: pulumi.decodeOptionalInput(
        map['roleType'],
        pulumi.decodeString,
      ),
    );
  }
}
