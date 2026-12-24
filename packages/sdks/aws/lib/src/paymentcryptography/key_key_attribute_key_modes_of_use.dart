// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KeyKeyAttributeKeyModesOfUse({
  /// Whether an AWS Payment Cryptography key can be used to decrypt data.
  final pulumi.Input<bool?>? decrypt,

  /// Whether an AWS Payment Cryptography key can be used to derive new keys.
  final pulumi.Input<bool?>? deriveKey,

  /// Whether an AWS Payment Cryptography key can be used to encrypt data.
  final pulumi.Input<bool?>? encrypt,

  /// Whether an AWS Payment Cryptography key can be used to generate and verify other card and PIN verification keys.
  final pulumi.Input<bool?>? generate,

  /// Whether an AWS Payment Cryptography key has no special restrictions other than the restrictions implied by KeyUsage.
  final pulumi.Input<bool?>? noRestrictions,

  /// Whether an AWS Payment Cryptography key can be used for signing.
  final pulumi.Input<bool?>? sign,

  /// Whether an AWS Payment Cryptography key can be used to unwrap other keys.
  final pulumi.Input<bool?>? unwrap,

  /// Whether an AWS Payment Cryptography key can be used to verify signatures.
  final pulumi.Input<bool?>? verify,

  /// Whether an AWS Payment Cryptography key can be used to wrap other keys.
  final pulumi.Input<bool?>? wrap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'decrypt': ?decrypt,
      'deriveKey': ?deriveKey,
      'encrypt': ?encrypt,
      'generate': ?generate,
      'noRestrictions': ?noRestrictions,
      'sign': ?sign,
      'unwrap': ?unwrap,
      'verify': ?verify,
      'wrap': ?wrap,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      decrypt: pulumi.decodeOptionalInput(map['decrypt'], pulumi.decodeBool),
      deriveKey: pulumi.decodeOptionalInput(
        map['deriveKey'],
        pulumi.decodeBool,
      ),
      encrypt: pulumi.decodeOptionalInput(map['encrypt'], pulumi.decodeBool),
      generate: pulumi.decodeOptionalInput(map['generate'], pulumi.decodeBool),
      noRestrictions: pulumi.decodeOptionalInput(
        map['noRestrictions'],
        pulumi.decodeBool,
      ),
      sign: pulumi.decodeOptionalInput(map['sign'], pulumi.decodeBool),
      unwrap: pulumi.decodeOptionalInput(map['unwrap'], pulumi.decodeBool),
      verify: pulumi.decodeOptionalInput(map['verify'], pulumi.decodeBool),
      wrap: pulumi.decodeOptionalInput(map['wrap'], pulumi.decodeBool),
    );
  }
}
