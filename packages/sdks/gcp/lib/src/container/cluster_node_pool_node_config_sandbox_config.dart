// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNodePoolNodeConfigSandboxConfig({
  /// Which sandbox to use for pods in the node pool. `sandbox_config.sandbox_type` is deprecated and will be removed in a future major release. Use `sandbox_config.type` instead.
  /// Accepted values are:
  ///
  /// * `"gvisor"`: Pods run within a gVisor sandbox.
  final pulumi.Input<String?>? sandboxType,

  /// Which sandbox to use for pods in the node pool.
  /// Accepted values are:
  ///
  /// * `"GVISOR"`: Pods run within a gVisor sandbox.
  /// * `"MICROVM"`: Pods run within a microVM sandbox.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sandboxType': ?sandboxType, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sandboxType: pulumi.decodeOptionalInput(
        map['sandboxType'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
