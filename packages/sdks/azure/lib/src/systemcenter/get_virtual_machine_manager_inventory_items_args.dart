// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_systemcenter_get_virtual_machine_manager_inventory_items_get_virtual_machine_manager_inventory_items_args_doc}
/// Arguments for getVirtualMachineManagerInventoryItems.
/// {@endtemplate}
/// {@macro pulumi_systemcenter_get_virtual_machine_manager_inventory_items_get_virtual_machine_manager_inventory_items_args_doc}
class const GetVirtualMachineManagerInventoryItemsArgs({
  /// The inventory type of the System Center Virtual Machine Manager Inventory Item. Possible values are `Cloud`, `VirtualMachine`, `VirtualMachineTemplate` and `VirtualNetwork`.
  required final pulumi.Input<String> inventoryType,

  /// The ID of the System Center Virtual Machine Manager Server.
  required final pulumi.Input<String> systemCenterVirtualMachineManagerServerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inventoryType': inventoryType,
      'systemCenterVirtualMachineManagerServerId':
          systemCenterVirtualMachineManagerServerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inventoryType: pulumi.decodeInput(
        map['inventoryType'],
        pulumi.decodeString,
      ),
      systemCenterVirtualMachineManagerServerId: pulumi.decodeInput(
        map['systemCenterVirtualMachineManagerServerId'],
        pulumi.decodeString,
      ),
    );
  }
}
