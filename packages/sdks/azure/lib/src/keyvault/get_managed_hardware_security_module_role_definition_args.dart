// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_keyvault_get_managed_hardware_security_module_role_definition_get_managed_hardware_security_module_role_definition_args_doc}
/// Arguments for getManagedHardwareSecurityModuleRoleDefinition.
/// {@endtemplate}
/// {@macro pulumi_keyvault_get_managed_hardware_security_module_role_definition_get_managed_hardware_security_module_role_definition_args_doc}
class const GetManagedHardwareSecurityModuleRoleDefinitionArgs({
  /// The ID of the Key Vault Managed Hardware Security Module.
  required final pulumi.Input<String> managedHsmId,

  /// The name in UUID notation of this Key Vault Managed Hardware Security Module Role Definition.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'managedHsmId': managedHsmId, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedHsmId: pulumi.decodeInput(
        map['managedHsmId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
