// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_keyvault_get_managed_hardware_security_module_key_get_managed_hardware_security_module_key_args_doc}
/// Arguments for getManagedHardwareSecurityModuleKey.
/// {@endtemplate}
/// {@macro pulumi_keyvault_get_managed_hardware_security_module_key_get_managed_hardware_security_module_key_args_doc}
class const GetManagedHardwareSecurityModuleKeyArgs({
  /// Specifies the ID of the Managed Hardware Security Module instance where the Secret resides, available on the `azure.keyvault.ManagedHardwareSecurityModuleKey` Data Source / Resource.
  ///
  /// &gt; **Note:** The Managed Hardware Security Module must be in the same subscription as the provider. If the Managed Hardware Security Module is in another subscription, you must create an aliased provider for that subscription.
  required final pulumi.Input<String> managedHsmId,

  /// Specifies the name of the Managed Hardware Security Module Key.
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
