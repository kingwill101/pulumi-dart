// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthConfigDecryptedCredentialUsernameAndPassword({
  /// Password to be used.
  ///
  /// &lt;a name="nestedDecryptedCredentialOauth2AuthorizationCode"&gt;&lt;/a&gt;The `oauth2AuthorizationCode` block supports:
  final pulumi.Input<String?>? password,

  /// Username to be used.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'password': ?password, 'username': ?username};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
