// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseInstanceSettingsPasswordValidationPolicy({
  /// Checks if the password is a combination of lowercase, uppercase, numeric, and non-alphanumeric characters.
  final pulumi.Input<String?>? complexity,

  /// Prevents the use of the username in the password.
  final pulumi.Input<bool?>? disallowUsernameSubstring,

  /// Enables or disable the password validation policy.
  ///
  /// The optional `settings.performance_capture_config`  subblock for instances declares Performance Capture configuration. It contains:
  required final pulumi.Input<bool> enablePasswordPolicy,

  /// Specifies the minimum number of characters that the password must have.
  final pulumi.Input<int?>? minLength,

  /// Specifies the minimum duration after which you can change the password.
  final pulumi.Input<String?>? passwordChangeInterval,

  /// Specifies the number of previous passwords that you can't reuse.
  final pulumi.Input<int?>? reuseInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'complexity': ?complexity,
      'disallowUsernameSubstring': ?disallowUsernameSubstring,
      'enablePasswordPolicy': enablePasswordPolicy,
      'minLength': ?minLength,
      'passwordChangeInterval': ?passwordChangeInterval,
      'reuseInterval': ?reuseInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      complexity: pulumi.decodeOptionalInput(
        map['complexity'],
        pulumi.decodeString,
      ),
      disallowUsernameSubstring: pulumi.decodeOptionalInput(
        map['disallowUsernameSubstring'],
        pulumi.decodeBool,
      ),
      enablePasswordPolicy: pulumi.decodeInput(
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
