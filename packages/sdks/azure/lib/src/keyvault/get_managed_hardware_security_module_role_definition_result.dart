// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_hardware_security_module_role_definition_permission.dart';

/// Result data returned by getManagedHardwareSecurityModuleRoleDefinition.
class const GetManagedHardwareSecurityModuleRoleDefinitionResult({
  /// A list of assignable role scopes. Possible values are `/` and `/keys`.
  final List<String>? assignableScopes,

  /// A text description of the Key Vault Managed Hardware Security Module Role Definition.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? managedHsmId,
  final String? name,

  /// A `permission` block as defined below.
  final List<GetManagedHardwareSecurityModuleRoleDefinitionPermission>?
  permissions,

  /// The ID of the Key Vault Managed Hardware Security Module Role Definition resource without base url.
  final String? resourceManagerId,

  /// The display name of the Key Vault Managed Hardware Security Module Role Definition.
  final String? roleName,

  /// The type of the Key Vault Managed Hardware Security Module Role Definition. Possible values are `AKVBuiltInRole` and `CustomRole`.
  final String? roleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignableScopes': ?assignableScopes,
      'description': ?description,
      'id': ?id,
      'managedHsmId': ?managedHsmId,
      'name': ?name,
      'permissions': ?switch (permissions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetManagedHardwareSecurityModuleRoleDefinitionPermission,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceManagerId': ?resourceManagerId,
      'roleName': ?roleName,
      'roleType': ?roleType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignableScopes: pulumi.decodeOptional(
        map['assignableScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      managedHsmId: pulumi.decodeOptional(
        map['managedHsmId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptional(
        map['permissions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedHardwareSecurityModuleRoleDefinitionPermission.fromMap,
        ),
      ),
      resourceManagerId: pulumi.decodeOptional(
        map['resourceManagerId'],
        pulumi.decodeString,
      ),
      roleName: pulumi.decodeOptional(map['roleName'], pulumi.decodeString),
      roleType: pulumi.decodeOptional(map['roleType'], pulumi.decodeString),
    );
  }
}
