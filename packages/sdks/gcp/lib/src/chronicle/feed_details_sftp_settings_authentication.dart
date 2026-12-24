// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeedDetailsSftpSettingsAuthentication({
  /// Password. Used for username and password authentication.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? password,

  /// Private key. Used for private key authentication.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? privateKey,

  /// Private key passphrase. Used for private key authentication.
  final pulumi.Input<String?>? privateKeyPassphrase,

  /// Username. Used for username and password authentication.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password': ?password,
      'privateKey': ?privateKey,
      'privateKeyPassphrase': ?privateKeyPassphrase,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      privateKeyPassphrase: pulumi.decodeOptionalInput(
        map['privateKeyPassphrase'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
