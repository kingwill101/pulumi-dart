// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A TPU accelerator configuration.
class const AcceleratorConfigResponseTpuV2alpha1({
  /// Topology of TPU in chips.
  required final pulumi.Input<String> topology,

  /// Type of TPU.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'topology': topology, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      topology: pulumi.decodeInput(map['topology'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
