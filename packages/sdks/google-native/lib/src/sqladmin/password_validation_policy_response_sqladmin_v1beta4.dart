// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Database instance local user password validation policy
class const PasswordValidationPolicyResponseSqladminV1beta4({
  /// The complexity of the password.
  required final pulumi.Input<String> complexity,

  /// Disallow credentials that have been previously compromised by a public data breach.
  required final pulumi.Input<bool> disallowCompromisedCredentials,

  /// Disallow username as a part of the password.
  required final pulumi.Input<bool> disallowUsernameSubstring,

  /// Whether the password policy is enabled or not.
  required final pulumi.Input<bool> enablePasswordPolicy,

  /// Minimum number of characters allowed.
  required final pulumi.Input<int> minLength,

  /// Minimum interval after which the password can be changed. This flag is only supported for PostgreSQL.
  required final pulumi.Input<String> passwordChangeInterval,

  /// Number of previous passwords that cannot be reused.
  required final pulumi.Input<int> reuseInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'complexity': complexity,
      'disallowCompromisedCredentials': disallowCompromisedCredentials,
      'disallowUsernameSubstring': disallowUsernameSubstring,
      'enablePasswordPolicy': enablePasswordPolicy,
      'minLength': minLength,
      'passwordChangeInterval': passwordChangeInterval,
      'reuseInterval': reuseInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      complexity: pulumi.decodeInput(map['complexity'], pulumi.decodeString),
      disallowCompromisedCredentials: pulumi.decodeInput(
        map['disallowCompromisedCredentials'],
        pulumi.decodeBool,
      ),
      disallowUsernameSubstring: pulumi.decodeInput(
        map['disallowUsernameSubstring'],
        pulumi.decodeBool,
      ),
      enablePasswordPolicy: pulumi.decodeInput(
        map['enablePasswordPolicy'],
        pulumi.decodeBool,
      ),
      minLength: pulumi.decodeInput(map['minLength'], pulumi.decodeInt),
      passwordChangeInterval: pulumi.decodeInput(
        map['passwordChangeInterval'],
        pulumi.decodeString,
      ),
      reuseInterval: pulumi.decodeInput(map['reuseInterval'], pulumi.decodeInt),
    );
  }
}
