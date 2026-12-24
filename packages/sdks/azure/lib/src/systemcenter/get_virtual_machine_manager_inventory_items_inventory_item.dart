// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualMachineManagerInventoryItemsInventoryItem({
  /// The ID of the System Center Virtual Machine Manager Inventory Item.
  required final pulumi.Input<String> id,

  /// The name of the System Center Virtual Machine Manager Inventory Item.
  required final pulumi.Input<String> name,

  /// The UUID of the System Center Virtual Machine Manager Inventory Item that is assigned by System Center Virtual Machine Manager.
  required final pulumi.Input<String> uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'name': name, 'uuid': uuid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      uuid: pulumi.decodeInput(map['uuid'], pulumi.decodeString),
    );
  }
}
