// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_siterecovery_get_protection_container_get_protection_container_args_doc}
/// Arguments for getProtectionContainer.
/// {@endtemplate}
/// {@macro pulumi_siterecovery_get_protection_container_get_protection_container_args_doc}
class const GetProtectionContainerArgs({
  /// Specifies the name of the protection container.
  required final pulumi.Input<String> name,

  /// The name of the fabric that contains the protection container.
  required final pulumi.Input<String> recoveryFabricName,

  /// The name of the Recovery Services Vault that the protection container is associated witth.
  required final pulumi.Input<String> recoveryVaultName,

  /// The name of the resource group in which the associated protection container resides.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'recoveryFabricName': recoveryFabricName,
      'recoveryVaultName': recoveryVaultName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      recoveryFabricName: pulumi.decodeInput(
        map['recoveryFabricName'],
        pulumi.decodeString,
      ),
      recoveryVaultName: pulumi.decodeInput(
        map['recoveryVaultName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
