// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Image registry credential.
class const ImageRegistryCredentialResponse({
  /// The password for the private registry. The password is required for create or update operations, however it is not returned in the get or list operations.
  final pulumi.Input<String?>? password,

  /// Docker image registry server, without protocol such as `http` and `https`.
  required final pulumi.Input<String> server,

  /// The username for the private registry.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password': ?password,
      'server': server,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
