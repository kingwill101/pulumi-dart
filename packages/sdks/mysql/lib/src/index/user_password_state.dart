// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering UserPassword resources.
class const UserPasswordState({
  /// The encrypted password, base64 encoded.
  final pulumi.Input<String?>? encryptedPassword,

  /// The source host of the user. Defaults to `localhost`.
  final pulumi.Input<String?>? host,

  /// The fingerprint of the PGP key used to encrypt the password
  final pulumi.Input<String?>? keyFingerprint,

  /// Either a base-64 encoded PGP public key, or a keybase username in the form `keybase:some_person_that_exists`.
  final pulumi.Input<String?>? pgpKey,

  /// The IAM user to associate with this access key.
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptedPassword': ?encryptedPassword,
      'host': ?host,
      'keyFingerprint': ?keyFingerprint,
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
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      keyFingerprint: pulumi.decodeOptionalInput(
        map['keyFingerprint'],
        pulumi.decodeString,
      ),
      pgpKey: pulumi.decodeOptionalInput(map['pgpKey'], pulumi.decodeString),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
