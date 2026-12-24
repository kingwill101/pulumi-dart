// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ClusterUser configures user principals for an RBAC policy.
class const ClusterUserResponse({
  /// The name of the user, e.g. `my-gcp-id@gmail.com`.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'username': username};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
