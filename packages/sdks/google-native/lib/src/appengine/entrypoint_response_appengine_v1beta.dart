// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The entrypoint for the application.
class const EntrypointResponseAppengineV1beta({
  /// The format should be a shell command that can be fed to bash -c.
  required final pulumi.Input<String> shell,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'shell': shell};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(shell: pulumi.decodeInput(map['shell'], pulumi.decodeString));
  }
}
