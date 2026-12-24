// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SandboxConfig contains configurations of the sandbox to use for the node.
class const SandboxConfigResponseContainerV1beta1({
  /// Type of the sandbox to use for the node (e.g. 'gvisor')
  required final pulumi.Input<String> sandboxType,

  /// Type of the sandbox to use for the node.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sandboxType': sandboxType, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sandboxType: pulumi.decodeInput(map['sandboxType'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
