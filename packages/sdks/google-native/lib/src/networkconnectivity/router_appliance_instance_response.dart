// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A router appliance instance is a Compute Engine virtual machine (VM) instance that acts as a BGP speaker. A router appliance instance is specified by the URI of the VM and the internal IP address of one of the VM's network interfaces.
class const RouterApplianceInstanceResponse({
  /// The IP address on the VM to use for peering.
  required final pulumi.Input<String> ipAddress,

  /// The URI of the VM.
  required final pulumi.Input<String> virtualMachine,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddress': ipAddress,
      'virtualMachine': virtualMachine,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      virtualMachine: pulumi.decodeInput(
        map['virtualMachine'],
        pulumi.decodeString,
      ),
    );
  }
}
