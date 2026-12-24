// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterWorkloadAltsConfig({
  /// Whether the alts handshaker should be enabled or not for direct-path. Requires Workload Identity (workloadPool must be non-empty).
  required final pulumi.Input<bool> enableAlts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableAlts': enableAlts};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableAlts: pulumi.decodeInput(map['enableAlts'], pulumi.decodeBool),
    );
  }
}
