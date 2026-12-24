// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A router appliance instance is a Compute Engine virtual machine (VM) instance that acts as a BGP speaker. A router appliance instance is specified by the URI of the VM and the internal IP address of one of the VM's network interfaces.
class const RouterApplianceInstance({
  /// The IP address on the VM to use for peering.
  final pulumi.Input<String?>? ipAddress,

  /// The URI of the VM.
  final pulumi.Input<String?>? virtualMachine,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddress': ?ipAddress,
      'virtualMachine': ?virtualMachine,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      virtualMachine: pulumi.decodeOptionalInput(
        map['virtualMachine'],
        pulumi.decodeString,
      ),
    );
  }
}
