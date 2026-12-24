// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Read-only password status.
class const PasswordStatusResponseSqladminV1beta4({
  /// If true, user does not have login privileges.
  required final pulumi.Input<bool> locked,

  /// The expiration time of the current password.
  required final pulumi.Input<String> passwordExpirationTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locked': locked,
      'passwordExpirationTime': passwordExpirationTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locked: pulumi.decodeInput(map['locked'], pulumi.decodeBool),
      passwordExpirationTime: pulumi.decodeInput(
        map['passwordExpirationTime'],
        pulumi.decodeString,
      ),
    );
  }
}
