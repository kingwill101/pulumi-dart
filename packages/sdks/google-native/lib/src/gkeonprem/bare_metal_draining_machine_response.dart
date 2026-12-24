// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a machine that is currently draining.
class const BareMetalDrainingMachineResponse({
  /// Draining machine IP address.
  required final pulumi.Input<String> nodeIp,

  /// The count of pods yet to drain.
  required final pulumi.Input<int> podCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nodeIp': nodeIp, 'podCount': podCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeIp: pulumi.decodeInput(map['nodeIp'], pulumi.decodeString),
      podCount: pulumi.decodeInput(map['podCount'], pulumi.decodeInt),
    );
  }
}
