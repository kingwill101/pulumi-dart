// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpokeLinkedRouterApplianceInstancesInstance({
  /// The IP address on the VM to use for peering.
  required final pulumi.Input<String> ipAddress,

  /// The URI of the virtual machine resource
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
