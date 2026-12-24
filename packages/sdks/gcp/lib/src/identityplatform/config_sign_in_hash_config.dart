// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigSignInHashConfig({
  /// Different password hash algorithms used in Identity Toolkit.
  final pulumi.Input<String?>? algorithm,

  /// Memory cost for hash calculation. Used by scrypt and other similar password derivation algorithms. See https://tools.ietf.org/html/rfc7914 for explanation of field.
  final pulumi.Input<int?>? memoryCost,

  /// How many rounds for hash calculation. Used by scrypt and other similar password derivation algorithms.
  final pulumi.Input<int?>? rounds,

  /// Non-printable character to be inserted between the salt and plain text password in base64.
  final pulumi.Input<String?>? saltSeparator,

  /// Signer key in base64.
  final pulumi.Input<String?>? signerKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': ?algorithm,
      'memoryCost': ?memoryCost,
      'rounds': ?rounds,
      'saltSeparator': ?saltSeparator,
      'signerKey': ?signerKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeOptionalInput(
        map['algorithm'],
        pulumi.decodeString,
      ),
      memoryCost: pulumi.decodeOptionalInput(
        map['memoryCost'],
        pulumi.decodeInt,
      ),
      rounds: pulumi.decodeOptionalInput(map['rounds'], pulumi.decodeInt),
      saltSeparator: pulumi.decodeOptionalInput(
        map['saltSeparator'],
        pulumi.decodeString,
      ),
      signerKey: pulumi.decodeOptionalInput(
        map['signerKey'],
        pulumi.decodeString,
      ),
    );
  }
}
