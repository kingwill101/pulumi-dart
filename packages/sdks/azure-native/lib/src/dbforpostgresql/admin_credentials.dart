// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Credentials of administrator users for source and target servers.
class const AdminCredentials({
  /// Password for the user of the source server.
  required final pulumi.Input<String> sourceServerPassword,

  /// Password for the user of the target server.
  required final pulumi.Input<String> targetServerPassword,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceServerPassword': sourceServerPassword,
      'targetServerPassword': targetServerPassword,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceServerPassword: pulumi.decodeInput(
        map['sourceServerPassword'],
        pulumi.decodeString,
      ),
      targetServerPassword: pulumi.decodeInput(
        map['targetServerPassword'],
        pulumi.decodeString,
      ),
    );
  }
}
