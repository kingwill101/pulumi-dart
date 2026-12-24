// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AccountPasswordPolicy resources.
class const AccountPasswordPolicyState({
  /// Whether to allow users to change their own password
  final pulumi.Input<bool?>? allowUsersToChangePassword,

  /// Indicates whether passwords in the account expire. Returns `true` if `maxPasswordAge` contains a value greater than `0`. Returns `false` if it is `0` or _not present_.
  final pulumi.Input<bool?>? expirePasswords,

  /// Whether users are prevented from setting a new password after their password has expired (i.e., require administrator reset)
  final pulumi.Input<bool?>? hardExpiry,

  /// The number of days that an user password is valid.
  final pulumi.Input<int?>? maxPasswordAge,

  /// Minimum length to require for user passwords.
  final pulumi.Input<int?>? minimumPasswordLength,

  /// The number of previous passwords that users are prevented from reusing.
  final pulumi.Input<int?>? passwordReusePrevention,

  /// Whether to require lowercase characters for user passwords.
  final pulumi.Input<bool?>? requireLowercaseCharacters,

  /// Whether to require numbers for user passwords.
  final pulumi.Input<bool?>? requireNumbers,

  /// Whether to require symbols for user passwords.
  final pulumi.Input<bool?>? requireSymbols,

  /// Whether to require uppercase characters for user passwords.
  final pulumi.Input<bool?>? requireUppercaseCharacters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowUsersToChangePassword': ?allowUsersToChangePassword,
      'expirePasswords': ?expirePasswords,
      'hardExpiry': ?hardExpiry,
      'maxPasswordAge': ?maxPasswordAge,
      'minimumPasswordLength': ?minimumPasswordLength,
      'passwordReusePrevention': ?passwordReusePrevention,
      'requireLowercaseCharacters': ?requireLowercaseCharacters,
      'requireNumbers': ?requireNumbers,
      'requireSymbols': ?requireSymbols,
      'requireUppercaseCharacters': ?requireUppercaseCharacters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowUsersToChangePassword: pulumi.decodeOptionalInput(
        map['allowUsersToChangePassword'],
        pulumi.decodeBool,
      ),
      expirePasswords: pulumi.decodeOptionalInput(
        map['expirePasswords'],
        pulumi.decodeBool,
      ),
      hardExpiry: pulumi.decodeOptionalInput(
        map['hardExpiry'],
        pulumi.decodeBool,
      ),
      maxPasswordAge: pulumi.decodeOptionalInput(
        map['maxPasswordAge'],
        pulumi.decodeInt,
      ),
      minimumPasswordLength: pulumi.decodeOptionalInput(
        map['minimumPasswordLength'],
        pulumi.decodeInt,
      ),
      passwordReusePrevention: pulumi.decodeOptionalInput(
        map['passwordReusePrevention'],
        pulumi.decodeInt,
      ),
      requireLowercaseCharacters: pulumi.decodeOptionalInput(
        map['requireLowercaseCharacters'],
        pulumi.decodeBool,
      ),
      requireNumbers: pulumi.decodeOptionalInput(
        map['requireNumbers'],
        pulumi.decodeBool,
      ),
      requireSymbols: pulumi.decodeOptionalInput(
        map['requireSymbols'],
        pulumi.decodeBool,
      ),
      requireUppercaseCharacters: pulumi.decodeOptionalInput(
        map['requireUppercaseCharacters'],
        pulumi.decodeBool,
      ),
    );
  }
}
