// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_siterecovery_fabric_fabric_args_doc}
/// The set of arguments for Fabric.
/// {@endtemplate}
/// {@macro pulumi_siterecovery_fabric_fabric_args_doc}
class const FabricArgs({
  /// In what region should the fabric be located. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the network mapping. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the vault that should be updated. Changing this forces a new resource to be created.
  required final pulumi.Input<String> recoveryVaultName,

  /// Name of the resource group where the vault that should be updated is located. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'name': ?name,
      'recoveryVaultName': recoveryVaultName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
