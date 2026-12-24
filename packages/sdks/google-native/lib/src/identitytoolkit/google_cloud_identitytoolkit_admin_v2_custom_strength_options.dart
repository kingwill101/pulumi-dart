// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Custom strength options to enforce on user passwords.
class const GoogleCloudIdentitytoolkitAdminV2CustomStrengthOptions({
  /// The password must contain a lower case character.
  final pulumi.Input<bool?>? containsLowercaseCharacter,

  /// The password must contain a non alpha numeric character.
  final pulumi.Input<bool?>? containsNonAlphanumericCharacter,

  /// The password must contain a number.
  final pulumi.Input<bool?>? containsNumericCharacter,

  /// The password must contain an upper case character.
  final pulumi.Input<bool?>? containsUppercaseCharacter,

  /// Maximum password length. No default max length
  final pulumi.Input<int?>? maxPasswordLength,

  /// Minimum password length. Range from 6 to 30
  final pulumi.Input<int?>? minPasswordLength,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containsLowercaseCharacter': ?containsLowercaseCharacter,
      'containsNonAlphanumericCharacter': ?containsNonAlphanumericCharacter,
      'containsNumericCharacter': ?containsNumericCharacter,
      'containsUppercaseCharacter': ?containsUppercaseCharacter,
      'maxPasswordLength': ?maxPasswordLength,
      'minPasswordLength': ?minPasswordLength,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containsLowercaseCharacter: pulumi.decodeOptionalInput(
        map['containsLowercaseCharacter'],
        pulumi.decodeBool,
      ),
      containsNonAlphanumericCharacter: pulumi.decodeOptionalInput(
        map['containsNonAlphanumericCharacter'],
        pulumi.decodeBool,
      ),
      containsNumericCharacter: pulumi.decodeOptionalInput(
        map['containsNumericCharacter'],
        pulumi.decodeBool,
      ),
      containsUppercaseCharacter: pulumi.decodeOptionalInput(
        map['containsUppercaseCharacter'],
        pulumi.decodeBool,
      ),
      maxPasswordLength: pulumi.decodeOptionalInput(
        map['maxPasswordLength'],
        pulumi.decodeInt,
      ),
      minPasswordLength: pulumi.decodeOptionalInput(
        map['minPasswordLength'],
        pulumi.decodeInt,
      ),
    );
  }
}
