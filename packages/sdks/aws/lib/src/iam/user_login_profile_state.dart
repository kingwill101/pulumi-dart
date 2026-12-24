// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering UserLoginProfile resources.
class const UserLoginProfileState({
  /// The encrypted password, base64 encoded. Only available if password was handled on resource creation, not import.
  final pulumi.Input<String?>? encryptedPassword,

  /// The fingerprint of the PGP key used to encrypt the password. Only available if password was handled on this provider resource creation, not import.
  final pulumi.Input<String?>? keyFingerprint,

  /// The plain text password, only available when `pgpKey` is not provided.
  final pulumi.Input<String?>? password,

  /// The length of the generated password on resource creation. Only applies on resource creation. Drift detection is not possible with this argument. Default value is `20`.
  final pulumi.Input<int?>? passwordLength,

  /// Whether the user should be forced to reset the generated password on resource creation. Only applies on resource creation.
  final pulumi.Input<bool?>? passwordResetRequired,

  /// Either a base-64 encoded PGP public key, or a keybase username in the form `keybase:username`. Only applies on resource creation. Drift detection is not possible with this argument.
  final pulumi.Input<String?>? pgpKey,

  /// The IAM user's name.
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptedPassword': ?encryptedPassword,
      'keyFingerprint': ?keyFingerprint,
      'password': ?password,
      'passwordLength': ?passwordLength,
      'passwordResetRequired': ?passwordResetRequired,
      'pgpKey': ?pgpKey,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptedPassword: pulumi.decodeOptionalInput(
        map['encryptedPassword'],
        pulumi.decodeString,
      ),
      keyFingerprint: pulumi.decodeOptionalInput(
        map['keyFingerprint'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      passwordLength: pulumi.decodeOptionalInput(
        map['passwordLength'],
        pulumi.decodeInt,
      ),
      passwordResetRequired: pulumi.decodeOptionalInput(
        map['passwordResetRequired'],
        pulumi.decodeBool,
      ),
      pgpKey: pulumi.decodeOptionalInput(map['pgpKey'], pulumi.decodeString),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
