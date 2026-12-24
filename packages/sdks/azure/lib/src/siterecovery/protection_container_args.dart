// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_siterecovery_protection_container_protection_container_args_doc}
/// The set of arguments for ProtectionContainer.
/// {@endtemplate}
/// {@macro pulumi_siterecovery_protection_container_protection_container_args_doc}
class const ProtectionContainerArgs({
  /// The name of the protection container. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Name of fabric that should contain this protection container. Changing this forces a new resource to be created.
  required final pulumi.Input<String> recoveryFabricName,

  /// The name of the vault that should be updated. Changing this forces a new resource to be created.
  required final pulumi.Input<String> recoveryVaultName,

  /// Name of the resource group where the vault that should be updated is located. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'recoveryFabricName': recoveryFabricName,
      'recoveryVaultName': recoveryVaultName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
