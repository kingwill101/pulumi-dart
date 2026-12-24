// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserPoolPasswordPolicy({
  /// Minimum length of the password policy that you have set.
  final pulumi.Input<int?>? minimumLength,

  /// Number of previous passwords that you want Amazon Cognito to restrict each user from reusing. Users can't set a password that matches any of number of previous passwords specified by this argument. A value of 0 means that password history is not enforced. Valid values are between 0 and 24.
  ///
  /// **Note:** This argument requires advanced security features to be active in the user pool.
  final pulumi.Input<int?>? passwordHistorySize,

  /// Whether you have required users to use at least one lowercase letter in their password.
  final pulumi.Input<bool?>? requireLowercase,

  /// Whether you have required users to use at least one number in their password.
  final pulumi.Input<bool?>? requireNumbers,

  /// Whether you have required users to use at least one symbol in their password.
  final pulumi.Input<bool?>? requireSymbols,

  /// Whether you have required users to use at least one uppercase letter in their password.
  final pulumi.Input<bool?>? requireUppercase,

  /// In the password policy you have set, refers to the number of days a temporary password is valid. If the user does not sign-in during this time, their password will need to be reset by an administrator.
  final pulumi.Input<int?>? temporaryPasswordValidityDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minimumLength': ?minimumLength,
      'passwordHistorySize': ?passwordHistorySize,
      'requireLowercase': ?requireLowercase,
      'requireNumbers': ?requireNumbers,
      'requireSymbols': ?requireSymbols,
      'requireUppercase': ?requireUppercase,
      'temporaryPasswordValidityDays': ?temporaryPasswordValidityDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minimumLength: pulumi.decodeOptionalInput(
        map['minimumLength'],
        pulumi.decodeInt,
      ),
      passwordHistorySize: pulumi.decodeOptionalInput(
        map['passwordHistorySize'],
        pulumi.decodeInt,
      ),
      requireLowercase: pulumi.decodeOptionalInput(
        map['requireLowercase'],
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
      requireUppercase: pulumi.decodeOptionalInput(
        map['requireUppercase'],
        pulumi.decodeBool,
      ),
      temporaryPasswordValidityDays: pulumi.decodeOptionalInput(
        map['temporaryPasswordValidityDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
