// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_crypto_key_response.dart';

/// Pseudonymization method that generates surrogates via cryptographic hashing. Uses SHA-256. The key size must be either 32 or 64 bytes. Outputs a base64 encoded representation of the hashed output (for example, L7k0BHmF1ha5U3NfGykjro4xWi1MPVQPjhMAZbSV9mM=). Currently, only string and integer values can be hashed. See https://cloud.google.com/dlp/docs/pseudonymization to learn more.
class const GooglePrivacyDlpV2CryptoHashConfigResponse({
  /// The key used by the hash function.
  required final pulumi.Input<GooglePrivacyDlpV2CryptoKeyResponse> cryptoKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cryptoKey':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2CryptoKeyResponse,
            Map<String, dynamic>
          >(cryptoKey, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cryptoKey: pulumi.decodeObjectInput(
        map['cryptoKey'],
        GooglePrivacyDlpV2CryptoKeyResponse.fromMap,
      ),
    );
  }
}
