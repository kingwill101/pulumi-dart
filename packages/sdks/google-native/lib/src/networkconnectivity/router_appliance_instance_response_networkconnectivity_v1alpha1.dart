// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// RouterAppliance represents a Router appliance which is specified by a VM URI and a NIC address.
class const RouterApplianceInstanceResponseNetworkconnectivityV1alpha1({
  /// The IP address of the network interface to use for peering.
  required final pulumi.Input<String> ipAddress,
  required final pulumi.Input<String> networkInterface,

  /// The URI of the virtual machine resource
  required final pulumi.Input<String> virtualMachine,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddress': ipAddress,
      'networkInterface': networkInterface,
      'virtualMachine': virtualMachine,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      networkInterface: pulumi.decodeInput(
        map['networkInterface'],
        pulumi.decodeString,
      ),
      virtualMachine: pulumi.decodeInput(
        map['virtualMachine'],
        pulumi.decodeString,
      ),
    );
  }
}
