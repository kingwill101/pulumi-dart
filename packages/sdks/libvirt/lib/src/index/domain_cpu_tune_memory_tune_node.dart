// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainCpuTuneMemoryTuneNode({
  /// Sets the bandwidth limit for a specific memory tuning node, affecting memory access speed and performance.
  required final pulumi.Input<double> bandwidth,

  /// Identifies the specific tuning node for memory adjustments, linking it to allocated memory resources.
  required final pulumi.Input<double> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bandwidth': bandwidth, 'id': id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidth: pulumi.decodeInput(map['bandwidth'], pulumi.decodeNumber),
      id: pulumi.decodeInput(map['id'], pulumi.decodeNumber),
    );
  }
}
