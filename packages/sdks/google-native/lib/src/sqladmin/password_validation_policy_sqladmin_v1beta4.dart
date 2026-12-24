// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'password_validation_policy_complexity_sqladmin_v1beta4.dart';

/// Database instance local user password validation policy
class const PasswordValidationPolicySqladminV1beta4({
  /// The complexity of the password.
  final pulumi.Input<PasswordValidationPolicyComplexitySqladminV1beta4?>?
  complexity,

  /// Disallow credentials that have been previously compromised by a public data breach.
  final pulumi.Input<bool?>? disallowCompromisedCredentials,

  /// Disallow username as a part of the password.
  final pulumi.Input<bool?>? disallowUsernameSubstring,

  /// Whether the password policy is enabled or not.
  final pulumi.Input<bool?>? enablePasswordPolicy,

  /// Minimum number of characters allowed.
  final pulumi.Input<int?>? minLength,

  /// Minimum interval after which the password can be changed. This flag is only supported for PostgreSQL.
  final pulumi.Input<String?>? passwordChangeInterval,

  /// Number of previous passwords that cannot be reused.
  final pulumi.Input<int?>? reuseInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'complexity':
          ?pulumi.Input.mapOptionalInputValue<
            PasswordValidationPolicyComplexitySqladminV1beta4,
            String
          >(complexity, (value) => value.wireValue),
      'disallowCompromisedCredentials': ?disallowCompromisedCredentials,
      'disallowUsernameSubstring': ?disallowUsernameSubstring,
      'enablePasswordPolicy': ?enablePasswordPolicy,
      'minLength': ?minLength,
      'passwordChangeInterval': ?passwordChangeInterval,
      'reuseInterval': ?reuseInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      complexity: pulumi.decodeEnumOptionalInput(
        map['complexity'],
        PasswordValidationPolicyComplexitySqladminV1beta4.fromValue,
      ),
      disallowCompromisedCredentials: pulumi.decodeOptionalInput(
        map['disallowCompromisedCredentials'],
        pulumi.decodeBool,
      ),
      disallowUsernameSubstring: pulumi.decodeOptionalInput(
        map['disallowUsernameSubstring'],
        pulumi.decodeBool,
      ),
      enablePasswordPolicy: pulumi.decodeOptionalInput(
        map['enablePasswordPolicy'],
        pulumi.decodeBool,
      ),
      minLength: pulumi.decodeOptionalInput(map['minLength'], pulumi.decodeInt),
      passwordChangeInterval: pulumi.decodeOptionalInput(
        map['passwordChangeInterval'],
        pulumi.decodeString,
      ),
      reuseInterval: pulumi.decodeOptionalInput(
        map['reuseInterval'],
        pulumi.decodeInt,
      ),
    );
  }
}
