// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_recoveryservices_get_protected_item_args_doc}
/// Arguments for getProtectedItem.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_get_protected_item_args_doc}
class const GetProtectedItemArgs({
  /// Container name associated with the backed up item.
  required final pulumi.Input<String> containerName,

  /// Fabric name associated with the backed up item.
  required final pulumi.Input<String> fabricName,

  /// OData filter options.
  final pulumi.Input<String?>? filter,

  /// Backed up item name whose details are to be fetched.
  required final pulumi.Input<String> protectedItemName,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> vaultName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': containerName,
      'fabricName': fabricName,
      'filter': ?filter,
      'protectedItemName': protectedItemName,
      'resourceGroupName': resourceGroupName,
      'vaultName': vaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      fabricName: pulumi.decodeInput(map['fabricName'], pulumi.decodeString),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      protectedItemName: pulumi.decodeInput(
        map['protectedItemName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vaultName: pulumi.decodeInput(map['vaultName'], pulumi.decodeString),
    );
  }
}
