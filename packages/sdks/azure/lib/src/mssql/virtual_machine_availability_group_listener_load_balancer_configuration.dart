// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineAvailabilityGroupListenerLoadBalancerConfiguration({
  /// The ID of the Load Balancer. Changing this forces a new resource to be created.
  required final pulumi.Input<String> loadBalancerId,

  /// The private IP Address of the listener. Changing this forces a new resource to be created.
  required final pulumi.Input<String> privateIpAddress,

  /// The probe port of the listener. Changing this forces a new resource to be created.
  required final pulumi.Input<int> probePort,

  /// Specifies a list of SQL Virtual Machine IDs. Changing this forces a new resource to be created.
  required final pulumi.Input<List<String>> sqlVirtualMachineIds,

  /// The ID of the Subnet to create the listener. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `sqlVirtualMachineIds` should match with the SQL Virtual Machines specified in `replica`.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loadBalancerId': loadBalancerId,
      'privateIpAddress': privateIpAddress,
      'probePort': probePort,
      'sqlVirtualMachineIds': sqlVirtualMachineIds,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loadBalancerId: pulumi.decodeInput(
        map['loadBalancerId'],
        pulumi.decodeString,
      ),
      privateIpAddress: pulumi.decodeInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      probePort: pulumi.decodeInput(map['probePort'], pulumi.decodeInt),
      sqlVirtualMachineIds: pulumi.decodeInput(
        map['sqlVirtualMachineIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
