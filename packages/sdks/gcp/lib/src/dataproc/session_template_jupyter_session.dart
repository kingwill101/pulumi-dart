// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SessionTemplateJupyterSession({
  /// Display name, shown in the Jupyter kernelspec card.
  final pulumi.Input<String?>? displayName,

  /// Kernel to be used with Jupyter interactive session.
  /// Possible values are: `PYTHON`, `SCALA`.
  final pulumi.Input<String?>? kernel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'displayName': ?displayName, 'kernel': ?kernel};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      kernel: pulumi.decodeOptionalInput(map['kernel'], pulumi.decodeString),
    );
  }
}
