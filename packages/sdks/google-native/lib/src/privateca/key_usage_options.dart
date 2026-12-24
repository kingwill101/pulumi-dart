// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// KeyUsage.KeyUsageOptions corresponds to the key usage values described in https://tools.ietf.org/html/rfc5280#section-4.2.1.3.
class const KeyUsageOptions({
  /// The key may be used to sign certificates.
  final pulumi.Input<bool?>? certSign,

  /// The key may be used for cryptographic commitments. Note that this may also be referred to as "non-repudiation".
  final pulumi.Input<bool?>? contentCommitment,

  /// The key may be used sign certificate revocation lists.
  final pulumi.Input<bool?>? crlSign,

  /// The key may be used to encipher data.
  final pulumi.Input<bool?>? dataEncipherment,

  /// The key may be used to decipher only.
  final pulumi.Input<bool?>? decipherOnly,

  /// The key may be used for digital signatures.
  final pulumi.Input<bool?>? digitalSignature,

  /// The key may be used to encipher only.
  final pulumi.Input<bool?>? encipherOnly,

  /// The key may be used in a key agreement protocol.
  final pulumi.Input<bool?>? keyAgreement,

  /// The key may be used to encipher other keys.
  final pulumi.Input<bool?>? keyEncipherment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certSign': ?certSign,
      'contentCommitment': ?contentCommitment,
      'crlSign': ?crlSign,
      'dataEncipherment': ?dataEncipherment,
      'decipherOnly': ?decipherOnly,
      'digitalSignature': ?digitalSignature,
      'encipherOnly': ?encipherOnly,
      'keyAgreement': ?keyAgreement,
      'keyEncipherment': ?keyEncipherment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certSign: pulumi.decodeOptionalInput(map['certSign'], pulumi.decodeBool),
      contentCommitment: pulumi.decodeOptionalInput(
        map['contentCommitment'],
        pulumi.decodeBool,
      ),
      crlSign: pulumi.decodeOptionalInput(map['crlSign'], pulumi.decodeBool),
      dataEncipherment: pulumi.decodeOptionalInput(
        map['dataEncipherment'],
        pulumi.decodeBool,
      ),
      decipherOnly: pulumi.decodeOptionalInput(
        map['decipherOnly'],
        pulumi.decodeBool,
      ),
      digitalSignature: pulumi.decodeOptionalInput(
        map['digitalSignature'],
        pulumi.decodeBool,
      ),
      encipherOnly: pulumi.decodeOptionalInput(
        map['encipherOnly'],
        pulumi.decodeBool,
      ),
      keyAgreement: pulumi.decodeOptionalInput(
        map['keyAgreement'],
        pulumi.decodeBool,
      ),
      keyEncipherment: pulumi.decodeOptionalInput(
        map['keyEncipherment'],
        pulumi.decodeBool,
      ),
    );
  }
}
