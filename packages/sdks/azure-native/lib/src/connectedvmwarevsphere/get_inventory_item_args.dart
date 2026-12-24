// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connectedvmwarevsphere_get_inventory_item_args_doc}
/// Arguments for getInventoryItem.
/// {@endtemplate}
/// {@macro pulumi_connectedvmwarevsphere_get_inventory_item_args_doc}
class const GetInventoryItemArgs({
  /// Name of the inventoryItem.
  required final pulumi.Input<String> inventoryItemName,

  /// The Resource Group Name.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the vCenter.
  required final pulumi.Input<String> vcenterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inventoryItemName': inventoryItemName,
      'resourceGroupName': resourceGroupName,
      'vcenterName': vcenterName,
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
      vcenterName: pulumi.decodeInput(map['vcenterName'], pulumi.decodeString),
    );
  }
}
