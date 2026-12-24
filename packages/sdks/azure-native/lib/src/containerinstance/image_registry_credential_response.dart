// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Image registry credential.
class const ImageRegistryCredentialResponse({
  /// The identity for the private registry.
  final pulumi.Input<String?>? identity,

  /// The identity URL for the private registry.
  final pulumi.Input<String?>? identityUrl,

  /// The password for the private registry.
  final pulumi.Input<String?>? password,

  /// The reference for the private registry password.
  final pulumi.Input<String?>? passwordReference,

  /// The Docker image registry server without a protocol such as "http" and "https".
  required final pulumi.Input<String> server,

  /// The username for the private registry.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity': ?identity,
      'identityUrl': ?identityUrl,
      'password': ?password,
      'passwordReference': ?passwordReference,
      'server': server,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalInput(
        map['identity'],
        pulumi.decodeString,
      ),
      identityUrl: pulumi.decodeOptionalInput(
        map['identityUrl'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      passwordReference: pulumi.decodeOptionalInput(
        map['passwordReference'],
        pulumi.decodeString,
      ),
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
