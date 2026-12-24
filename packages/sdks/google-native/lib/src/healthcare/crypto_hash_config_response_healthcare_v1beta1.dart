// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kms_wrapped_crypto_key_response_healthcare_v1beta1.dart';

/// Pseudonymization method that generates surrogates via cryptographic hashing. Uses SHA-256. Outputs a base64-encoded representation of the hashed output. For example, `L7k0BHmF1ha5U3NfGykjro4xWi1MPVQPjhMAZbSV9mM=`.
class const CryptoHashConfigResponseHealthcareV1beta1({
  /// An AES 128/192/256 bit key. Causes the hash to be computed based on this key. A default key is generated for each Deidentify operation and is used when neither crypto_key nor kms_wrapped is specified. Must not be set if kms_wrapped is set.
  required final pulumi.Input<String> cryptoKey,

  /// KMS wrapped key. Must not be set if crypto_key is set.
  required final pulumi.Input<KmsWrappedCryptoKeyResponseHealthcareV1beta1>
  kmsWrapped,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cryptoKey': cryptoKey,
      'kmsWrapped':
          pulumi.Input.mapInputValue<
            KmsWrappedCryptoKeyResponseHealthcareV1beta1,
            Map<String, dynamic>
          >(kmsWrapped, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cryptoKey: pulumi.decodeInput(map['cryptoKey'], pulumi.decodeString),
      kmsWrapped: pulumi.decodeObjectInput(
        map['kmsWrapped'],
        KmsWrappedCryptoKeyResponseHealthcareV1beta1.fromMap,
      ),
    );
  }
}
