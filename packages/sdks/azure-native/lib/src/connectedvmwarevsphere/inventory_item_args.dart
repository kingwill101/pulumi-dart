// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connectedvmwarevsphere_inventory_item_args_doc}
/// The set of arguments for InventoryItem.
/// {@endtemplate}
/// {@macro pulumi_connectedvmwarevsphere_inventory_item_args_doc}
class const InventoryItemArgs({
  /// Name of the inventoryItem.
  final pulumi.Input<String?>? inventoryItemName,

  /// They inventory type.
  required final pulumi.Input<dynamic> inventoryType,

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type; e.g. ApiApps are a kind of Microsoft.Web/sites type.  If supported, the resource provider must validate and persist this value.
  final pulumi.Input<String?>? kind,

  /// Gets or sets the tracked resource id corresponding to the inventory resource.
  final pulumi.Input<String?>? managedResourceId,

  /// Gets or sets the vCenter Managed Object name for the inventory item.
  final pulumi.Input<String?>? moName,

  /// Gets or sets the MoRef (Managed Object Reference) ID for the inventory item.
  final pulumi.Input<String?>? moRefId,

  /// The Resource Group Name.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the vCenter.
  required final pulumi.Input<String> vcenterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inventoryItemName': ?inventoryItemName,
      'inventoryType': inventoryType,
      'kind': ?kind,
      'managedResourceId': ?managedResourceId,
      'moName': ?moName,
      'moRefId': ?moRefId,
      'resourceGroupName': resourceGroupName,
      'vcenterName': vcenterName,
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
      managedResourceId: pulumi.decodeOptionalInput(
        map['managedResourceId'],
        pulumi.decodeString,
      ),
      moName: pulumi.decodeOptionalInput(map['moName'], pulumi.decodeString),
      moRefId: pulumi.decodeOptionalInput(map['moRefId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vcenterName: pulumi.decodeInput(map['vcenterName'], pulumi.decodeString),
    );
  }
}
