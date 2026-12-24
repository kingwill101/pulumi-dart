// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineAvailabilityGroupListenerMultiSubnetIpConfiguration({
  /// The private IP Address of the listener. Changing this forces a new resource to be created.
  required final pulumi.Input<String> privateIpAddress,

  /// The ID of the Sql Virtual Machine. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sqlVirtualMachineId,

  /// The ID of the Subnet to create the listener. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `sqlVirtualMachineId` should match with the SQL Virtual Machines specified in `replica`.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateIpAddress': privateIpAddress,
      'sqlVirtualMachineId': sqlVirtualMachineId,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateIpAddress: pulumi.decodeInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      sqlVirtualMachineId: pulumi.decodeInput(
        map['sqlVirtualMachineId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
