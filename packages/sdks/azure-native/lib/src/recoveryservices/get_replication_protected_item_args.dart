// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_recoveryservices_get_replication_protected_item_args_doc}
/// Arguments for getReplicationProtectedItem.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_get_replication_protected_item_args_doc}
class const GetReplicationProtectedItemArgs({
  /// Fabric unique name.
  required final pulumi.Input<String> fabricName,

  /// Protection container name.
  required final pulumi.Input<String> protectionContainerName,

  /// Replication protected item name.
  required final pulumi.Input<String> replicatedProtectedItemName,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricName': fabricName,
      'protectionContainerName': protectionContainerName,
      'replicatedProtectedItemName': replicatedProtectedItemName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricName: pulumi.decodeInput(map['fabricName'], pulumi.decodeString),
      protectionContainerName: pulumi.decodeInput(
        map['protectionContainerName'],
        pulumi.decodeString,
      ),
      replicatedProtectedItemName: pulumi.decodeInput(
        map['replicatedProtectedItemName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
