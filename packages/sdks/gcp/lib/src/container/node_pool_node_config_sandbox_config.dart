// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NodePoolNodeConfigSandboxConfig({
  /// Type of the sandbox to use for the node (e.g. 'gvisor'). Deprecated in favor of type.
  final pulumi.Input<String?>? sandboxType,

  /// Type of the sandbox to use for the node (e.g. 'GVISOR').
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
