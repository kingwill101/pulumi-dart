// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_scvmm_inventory_item_args_doc}
/// The set of arguments for InventoryItem.
/// {@endtemplate}
/// {@macro pulumi_scvmm_inventory_item_args_doc}
class const InventoryItemArgs({
  /// Name of the inventoryItem.
  final pulumi.Input<String?>? inventoryItemName,

  /// They inventory type.
  required final pulumi.Input<dynamic> inventoryType,

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type; e.g. ApiApps are a kind of Microsoft.Web/sites type.  If supported, the resource provider must validate and persist this value.
  final pulumi.Input<String?>? kind,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the VMMServer.
  required final pulumi.Input<String> vmmServerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inventoryItemName': ?inventoryItemName,
      'inventoryType': inventoryType,
      'kind': ?kind,
      'resourceGroupName': resourceGroupName,
      'vmmServerName': vmmServerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inventoryItemName: pulumi.decodeOptionalInput(
        map['inventoryItemName'],
        pulumi.decodeString,
      ),
      inventoryType: pulumi.decodeInput(map['inventoryType'], (value) => value),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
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
