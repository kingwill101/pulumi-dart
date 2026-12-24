// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsFieldTransformationInfoTypeTransformationsTransformationPrimitiveTransformationCryptoDeterministicConfigCryptoKeyKmsWrapped({
  /// The resource name of the KMS CryptoKey to use for unwrapping.
  required final pulumi.Input<String> cryptoKeyName,

  /// The wrapped data crypto key.
  /// A base64-encoded string.
  required final pulumi.Input<String> wrappedKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cryptoKeyName': cryptoKeyName,
      'wrappedKey': wrappedKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cryptoKeyName: pulumi.decodeInput(
        map['cryptoKeyName'],
        pulumi.decodeString,
      ),
      wrappedKey: pulumi.decodeInput(map['wrappedKey'], pulumi.decodeString),
    );
  }
}
