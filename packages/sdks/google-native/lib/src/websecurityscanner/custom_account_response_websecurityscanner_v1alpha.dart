// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes authentication configuration that uses a custom account.
class const CustomAccountResponseWebsecurityscannerV1alpha({
  /// The login form URL of the website.
  required final pulumi.Input<String> loginUrl,

  /// Input only. The password of the custom account. The credential is stored encrypted and not returned in any response nor included in audit logs.
  required final pulumi.Input<String> password,

  /// The user name of the custom account.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loginUrl': loginUrl,
      'password': password,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loginUrl: pulumi.decodeInput(map['loginUrl'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
