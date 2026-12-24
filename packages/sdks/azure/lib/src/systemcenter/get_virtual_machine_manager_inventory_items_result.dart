// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_machine_manager_inventory_items_inventory_item.dart';

/// Result data returned by getVirtualMachineManagerInventoryItems.
class const GetVirtualMachineManagerInventoryItemsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// One or more `inventoryItems` blocks as defined below.
  final List<GetVirtualMachineManagerInventoryItemsInventoryItem>?
  inventoryItems,
  final String? inventoryType,
  final String? systemCenterVirtualMachineManagerServerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'inventoryItems': ?switch (inventoryItems) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVirtualMachineManagerInventoryItemsInventoryItem,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'inventoryType': ?inventoryType,
      'systemCenterVirtualMachineManagerServerId':
          ?systemCenterVirtualMachineManagerServerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inventoryItems: pulumi.decodeOptional(
        map['inventoryItems'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualMachineManagerInventoryItemsInventoryItem.fromMap,
        ),
      ),
      inventoryType: pulumi.decodeOptional(
        map['inventoryType'],
        pulumi.decodeString,
      ),
      systemCenterVirtualMachineManagerServerId: pulumi.decodeOptional(
        map['systemCenterVirtualMachineManagerServerId'],
        pulumi.decodeString,
      ),
    );
  }
}
