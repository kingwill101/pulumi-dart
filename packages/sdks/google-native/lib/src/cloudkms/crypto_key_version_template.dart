// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'crypto_key_version_template_algorithm.dart';
import 'crypto_key_version_template_protection_level.dart';

/// A CryptoKeyVersionTemplate specifies the properties to use when creating a new CryptoKeyVersion, either manually with CreateCryptoKeyVersion or automatically as a result of auto-rotation.
class const CryptoKeyVersionTemplate({
  /// Algorithm to use when creating a CryptoKeyVersion based on this template. For backwards compatibility, GOOGLE_SYMMETRIC_ENCRYPTION is implied if both this field is omitted and CryptoKey.purpose is ENCRYPT_DECRYPT.
  required final pulumi.Input<CryptoKeyVersionTemplateAlgorithm> algorithm,

  /// ProtectionLevel to use when creating a CryptoKeyVersion based on this template. Immutable. Defaults to SOFTWARE.
  final pulumi.Input<CryptoKeyVersionTemplateProtectionLevel?>? protectionLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm':
          pulumi.Input.mapInputValue<CryptoKeyVersionTemplateAlgorithm, String>(
            algorithm,
            (value) => value.wireValue,
          ),
      'protectionLevel':
          ?pulumi.Input.mapOptionalInputValue<
            CryptoKeyVersionTemplateProtectionLevel,
            String
          >(protectionLevel, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeEnumInput(
        map['algorithm'],
        CryptoKeyVersionTemplateAlgorithm.fromValue,
      ),
      protectionLevel: pulumi.decodeEnumOptionalInput(
        map['protectionLevel'],
        CryptoKeyVersionTemplateProtectionLevel.fromValue,
      ),
    );
  }
}
