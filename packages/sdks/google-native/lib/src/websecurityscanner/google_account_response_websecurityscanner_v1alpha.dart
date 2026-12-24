// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes authentication configuration that uses a Google account.
class const GoogleAccountResponseWebsecurityscannerV1alpha({
  /// Input only. The password of the Google account. The credential is stored encrypted and not returned in any response nor included in audit logs.
  required final pulumi.Input<String> password,

  /// The user name of the Google account.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'password': password, 'username': username};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
