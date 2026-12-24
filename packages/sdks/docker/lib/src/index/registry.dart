// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a Docker container registry
class const Registry({
  /// The password to authenticate to the registry. Does not cause image rebuild when changed.
  final pulumi.Input<String?>? password,

  /// The URL of the Docker registry server
  final pulumi.Input<String?>? server,

  /// The username to authenticate to the registry. Does not cause image rebuild when changed.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password': ?password,
      'server': ?server,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      server: pulumi.decodeOptionalInput(map['server'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
