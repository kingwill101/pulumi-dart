// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a machine that is currently drained.
class const BareMetalDrainedMachineResponse({
  /// Drained machine IP address.
  required final pulumi.Input<String> nodeIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nodeIp': nodeIp};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(nodeIp: pulumi.decodeInput(map['nodeIp'], pulumi.decodeString));
  }
}
