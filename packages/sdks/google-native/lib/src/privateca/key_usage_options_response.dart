// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// KeyUsage.KeyUsageOptions corresponds to the key usage values described in https://tools.ietf.org/html/rfc5280#section-4.2.1.3.
class const KeyUsageOptionsResponse({
  /// The key may be used to sign certificates.
  required final pulumi.Input<bool> certSign,

  /// The key may be used for cryptographic commitments. Note that this may also be referred to as "non-repudiation".
  required final pulumi.Input<bool> contentCommitment,

  /// The key may be used sign certificate revocation lists.
  required final pulumi.Input<bool> crlSign,

  /// The key may be used to encipher data.
  required final pulumi.Input<bool> dataEncipherment,

  /// The key may be used to decipher only.
  required final pulumi.Input<bool> decipherOnly,

  /// The key may be used for digital signatures.
  required final pulumi.Input<bool> digitalSignature,

  /// The key may be used to encipher only.
  required final pulumi.Input<bool> encipherOnly,

  /// The key may be used in a key agreement protocol.
  required final pulumi.Input<bool> keyAgreement,

  /// The key may be used to encipher other keys.
  required final pulumi.Input<bool> keyEncipherment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certSign': certSign,
      'contentCommitment': contentCommitment,
      'crlSign': crlSign,
      'dataEncipherment': dataEncipherment,
      'decipherOnly': decipherOnly,
      'digitalSignature': digitalSignature,
      'encipherOnly': encipherOnly,
      'keyAgreement': keyAgreement,
      'keyEncipherment': keyEncipherment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certSign: pulumi.decodeInput(map['certSign'], pulumi.decodeBool),
      contentCommitment: pulumi.decodeInput(
        map['contentCommitment'],
        pulumi.decodeBool,
      ),
      crlSign: pulumi.decodeInput(map['crlSign'], pulumi.decodeBool),
      dataEncipherment: pulumi.decodeInput(
        map['dataEncipherment'],
        pulumi.decodeBool,
      ),
      decipherOnly: pulumi.decodeInput(map['decipherOnly'], pulumi.decodeBool),
      digitalSignature: pulumi.decodeInput(
        map['digitalSignature'],
        pulumi.decodeBool,
      ),
      encipherOnly: pulumi.decodeInput(map['encipherOnly'], pulumi.decodeBool),
      keyAgreement: pulumi.decodeInput(map['keyAgreement'], pulumi.decodeBool),
      keyEncipherment: pulumi.decodeInput(
        map['keyEncipherment'],
        pulumi.decodeBool,
      ),
    );
  }
}
