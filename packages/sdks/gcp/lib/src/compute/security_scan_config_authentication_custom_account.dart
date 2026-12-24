// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityScanConfigAuthenticationCustomAccount({
  /// The login form URL of the website.
  required final pulumi.Input<String> loginUrl,

  /// The password of the custom account. The credential is stored encrypted
  /// in GCP.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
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
