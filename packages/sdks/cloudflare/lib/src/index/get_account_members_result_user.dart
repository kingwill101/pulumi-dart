// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountMembersResultUser({
  /// The contact email address of the user.
  required final pulumi.Input<String> email,

  /// User's first name
  required final pulumi.Input<String> firstName,

  /// Identifier
  required final pulumi.Input<String> id,

  /// User's last name
  required final pulumi.Input<String> lastName,

  /// Indicates whether two-factor authentication is enabled for the user account. Does not apply to API authentication.
  required final pulumi.Input<bool> twoFactorAuthenticationEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'firstName': firstName,
      'id': id,
      'lastName': lastName,
      'twoFactorAuthenticationEnabled': twoFactorAuthenticationEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      firstName: pulumi.decodeInput(map['firstName'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lastName: pulumi.decodeInput(map['lastName'], pulumi.decodeString),
      twoFactorAuthenticationEnabled: pulumi.decodeInput(
        map['twoFactorAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
