// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthConfigDecryptedCredentialAuthToken({
  /// The token for the auth type.
  final pulumi.Input<String?>? token,

  /// Authentication type, e.g. "Basic", "Bearer", etc.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'token': ?token, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      token: pulumi.decodeOptionalInput(map['token'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
