// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Include to use an existing data crypto key wrapped by KMS. The wrapped key must be a 128-, 192-, or 256-bit key. Authorization requires the following IAM permissions when sending a request to perform a crypto transformation using a KMS-wrapped crypto key: dlp.kms.encrypt For more information, see [Creating a wrapped key] (https://cloud.google.com/dlp/docs/create-wrapped-key). Note: When you use Cloud KMS for cryptographic operations, [charges apply](https://cloud.google.com/kms/pricing).
class const GooglePrivacyDlpV2KmsWrappedCryptoKeyResponse({
  /// The resource name of the KMS CryptoKey to use for unwrapping.
  required final pulumi.Input<String> cryptoKeyName,

  /// The wrapped data crypto key.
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
