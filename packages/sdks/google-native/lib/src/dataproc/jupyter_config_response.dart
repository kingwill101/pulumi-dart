// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Jupyter configuration for an interactive session.
class const JupyterConfigResponse({
  /// Optional. Display name, shown in the Jupyter kernelspec card.
  required final pulumi.Input<String> displayName,

  /// Optional. Kernel
  required final pulumi.Input<String> kernel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'displayName': displayName, 'kernel': kernel};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      kernel: pulumi.decodeInput(map['kernel'], pulumi.decodeString),
    );
  }
}
