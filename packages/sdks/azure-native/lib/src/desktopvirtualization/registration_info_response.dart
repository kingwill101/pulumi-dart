// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a RegistrationInfo definition.
class const RegistrationInfoResponse({
  /// Expiration time of registration token.
  final pulumi.Input<String?>? expirationTime,

  /// The type of resetting the token.
  final pulumi.Input<String?>? registrationTokenOperation,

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
        pulumi.decodeString,
      ),
      token: pulumi.decodeOptionalInput(map['token'], pulumi.decodeString),
    );
  }
}
