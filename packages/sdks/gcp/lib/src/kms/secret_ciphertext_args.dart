// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kms_secret_ciphertext_secret_ciphertext_args_doc}
/// The set of arguments for SecretCiphertext.
/// {@endtemplate}
/// {@macro pulumi_kms_secret_ciphertext_secret_ciphertext_args_doc}
class const SecretCiphertextArgs({
  /// The additional authenticated data used for integrity checks during encryption and decryption.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? additionalAuthenticatedData,

  /// The full name of the CryptoKey that will be used to encrypt the provided plaintext.
  /// Format: `'projects/{{project}}/locations/{{location}}/keyRings/{{keyRing}}/cryptoKeys/{{cryptoKey}}'`
  required final pulumi.Input<String> cryptoKey,

  /// The plaintext to be encrypted.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  required final pulumi.Input<String> plaintext,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalAuthenticatedData': ?additionalAuthenticatedData,
      'cryptoKey': cryptoKey,
      'plaintext': plaintext,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalAuthenticatedData: pulumi.decodeOptionalInput(
        map['additionalAuthenticatedData'],
        pulumi.decodeString,
      ),
      cryptoKey: pulumi.decodeInput(map['cryptoKey'], pulumi.decodeString),
      plaintext: pulumi.decodeInput(map['plaintext'], pulumi.decodeString),
    );
  }
}
