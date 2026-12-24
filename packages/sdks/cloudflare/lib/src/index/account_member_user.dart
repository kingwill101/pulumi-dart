// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountMemberUser({
  /// The contact email address of the user.
  final pulumi.Input<String?>? email,

  /// User's first name
  final pulumi.Input<String?>? firstName,

  /// Identifier
  final pulumi.Input<String?>? id,

  /// User's last name
  final pulumi.Input<String?>? lastName,

  /// Indicates whether two-factor authentication is enabled for the user account. Does not apply to API authentication.
  final pulumi.Input<bool?>? twoFactorAuthenticationEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': ?email,
      'firstName': ?firstName,
      'id': ?id,
      'lastName': ?lastName,
      'twoFactorAuthenticationEnabled': ?twoFactorAuthenticationEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      firstName: pulumi.decodeOptionalInput(
        map['firstName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      lastName: pulumi.decodeOptionalInput(
        map['lastName'],
        pulumi.decodeString,
      ),
      twoFactorAuthenticationEnabled: pulumi.decodeOptionalInput(
        map['twoFactorAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
