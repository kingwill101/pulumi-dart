// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getHostPoolRegistrationToken.
class const GetHostPoolRegistrationTokenResult({
  /// Expiration time of registration token.
  final String? expirationTime,

  /// The type of resetting the token.
  final String? registrationTokenOperation,

  /// The registration token base64 encoded string.
  final String? token,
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
      expirationTime: pulumi.decodeOptional(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      registrationTokenOperation: pulumi.decodeOptional(
        map['registrationTokenOperation'],
        pulumi.decodeString,
      ),
      token: pulumi.decodeOptional(map['token'], pulumi.decodeString),
    );
  }
}
