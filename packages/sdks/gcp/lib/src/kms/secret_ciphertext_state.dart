// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SecretCiphertext resources.
class const SecretCiphertextState({
  /// The additional authenticated data used for integrity checks during encryption and decryption.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? additionalAuthenticatedData,

  /// Contains the result of encrypting the provided plaintext, encoded in base64.
  final pulumi.Input<String?>? ciphertext,

  /// The full name of the CryptoKey that will be used to encrypt the provided plaintext.
  /// Format: `'projects/{{project}}/locations/{{location}}/keyRings/{{keyRing}}/cryptoKeys/{{cryptoKey}}'`
  final pulumi.Input<String?>? cryptoKey,

  /// The plaintext to be encrypted.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? plaintext,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalAuthenticatedData': ?additionalAuthenticatedData,
      'ciphertext': ?ciphertext,
      'cryptoKey': ?cryptoKey,
      'plaintext': ?plaintext,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalAuthenticatedData: pulumi.decodeOptionalInput(
        map['additionalAuthenticatedData'],
        pulumi.decodeString,
      ),
      ciphertext: pulumi.decodeOptionalInput(
        map['ciphertext'],
        pulumi.decodeString,
      ),
      cryptoKey: pulumi.decodeOptionalInput(
        map['cryptoKey'],
        pulumi.decodeString,
      ),
      plaintext: pulumi.decodeOptionalInput(
        map['plaintext'],
        pulumi.decodeString,
      ),
    );
  }
}
