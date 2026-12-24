// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Custom strength options to enforce on user passwords.
class const GoogleCloudIdentitytoolkitAdminV2CustomStrengthOptionsResponse({
  /// The password must contain a lower case character.
  required final pulumi.Input<bool> containsLowercaseCharacter,

  /// The password must contain a non alpha numeric character.
  required final pulumi.Input<bool> containsNonAlphanumericCharacter,

  /// The password must contain a number.
  required final pulumi.Input<bool> containsNumericCharacter,

  /// The password must contain an upper case character.
  required final pulumi.Input<bool> containsUppercaseCharacter,

  /// Maximum password length. No default max length
  required final pulumi.Input<int> maxPasswordLength,

  /// Minimum password length. Range from 6 to 30
  required final pulumi.Input<int> minPasswordLength,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containsLowercaseCharacter': containsLowercaseCharacter,
      'containsNonAlphanumericCharacter': containsNonAlphanumericCharacter,
      'containsNumericCharacter': containsNumericCharacter,
      'containsUppercaseCharacter': containsUppercaseCharacter,
      'maxPasswordLength': maxPasswordLength,
      'minPasswordLength': minPasswordLength,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containsLowercaseCharacter: pulumi.decodeInput(
        map['containsLowercaseCharacter'],
        pulumi.decodeBool,
      ),
      containsNonAlphanumericCharacter: pulumi.decodeInput(
        map['containsNonAlphanumericCharacter'],
        pulumi.decodeBool,
      ),
      containsNumericCharacter: pulumi.decodeInput(
        map['containsNumericCharacter'],
        pulumi.decodeBool,
      ),
      containsUppercaseCharacter: pulumi.decodeInput(
        map['containsUppercaseCharacter'],
        pulumi.decodeBool,
      ),
      maxPasswordLength: pulumi.decodeInput(
        map['maxPasswordLength'],
        pulumi.decodeInt,
      ),
      minPasswordLength: pulumi.decodeInput(
        map['minPasswordLength'],
        pulumi.decodeInt,
      ),
    );
  }
}
