// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_scvmm_get_inventory_item_args_doc}
/// Arguments for getInventoryItem.
/// {@endtemplate}
/// {@macro pulumi_scvmm_get_inventory_item_args_doc}
class const GetInventoryItemArgs({
  /// Name of the inventoryItem.
  required final pulumi.Input<String> inventoryItemName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the VMMServer.
  required final pulumi.Input<String> vmmServerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inventoryItemName': inventoryItemName,
      'resourceGroupName': resourceGroupName,
      'vmmServerName': vmmServerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inventoryItemName: pulumi.decodeInput(
        map['inventoryItemName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vmmServerName: pulumi.decodeInput(
        map['vmmServerName'],
        pulumi.decodeString,
      ),
    );
  }
}
