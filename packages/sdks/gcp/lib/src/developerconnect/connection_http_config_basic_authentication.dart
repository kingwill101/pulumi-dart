// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionHttpConfigBasicAuthentication({
  /// The password SecretManager secret version to authenticate as.
  final pulumi.Input<String?>? passwordSecretVersion,

  /// The username to authenticate as.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'passwordSecretVersion': ?passwordSecretVersion,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      passwordSecretVersion: pulumi.decodeOptionalInput(
        map['passwordSecretVersion'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
