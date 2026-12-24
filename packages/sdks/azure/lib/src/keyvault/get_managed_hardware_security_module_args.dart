// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_keyvault_get_managed_hardware_security_module_get_managed_hardware_security_module_args_doc}
/// Arguments for getManagedHardwareSecurityModule.
/// {@endtemplate}
/// {@macro pulumi_keyvault_get_managed_hardware_security_module_get_managed_hardware_security_module_args_doc}
class const GetManagedHardwareSecurityModuleArgs({
  /// The name of the Key Vault Managed Hardware Security Module.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group in which the Key Vault Managed Hardware Security Module exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
