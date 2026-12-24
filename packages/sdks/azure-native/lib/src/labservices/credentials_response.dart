// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Credentials for a user on a lab VM.
class const CredentialsResponse({
  /// The username to use when signing in to lab VMs.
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
