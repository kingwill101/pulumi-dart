// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a RegistrationInfo definition.
class const RegistrationInfo({
  /// Expiration time of registration token.
  final pulumi.Input<String?>? expirationTime,

  /// The type of resetting the token.
  final pulumi.Input<dynamic>? registrationTokenOperation,

  /// The registration token base64 encoded string.
  final pulumi.Input<String?>? token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationTime': ?expirationTime,
      'registrationTokenOperation': ?registrationTokenOperation,
      'token': ?token,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationTime: pulumi.decodeOptionalInput(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      registrationTokenOperation: pulumi.decodeOptionalInput(
        map['registrationTokenOperation'],
        (value) => value,
      ),
      token: pulumi.decodeOptionalInput(map['token'], pulumi.decodeString),
    );
  }
}
