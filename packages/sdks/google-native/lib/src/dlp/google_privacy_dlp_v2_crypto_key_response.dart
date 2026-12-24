// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_kms_wrapped_crypto_key_response.dart';
import 'google_privacy_dlp_v2_transient_crypto_key_response.dart';
import 'google_privacy_dlp_v2_unwrapped_crypto_key_response.dart';

/// This is a data encryption key (DEK) (as opposed to a key encryption key (KEK) stored by Cloud Key Management Service (Cloud KMS). When using Cloud KMS to wrap or unwrap a DEK, be sure to set an appropriate IAM policy on the KEK to ensure an attacker cannot unwrap the DEK.
class const GooglePrivacyDlpV2CryptoKeyResponse({
  /// Key wrapped using Cloud KMS
  required final pulumi.Input<GooglePrivacyDlpV2KmsWrappedCryptoKeyResponse>
  kmsWrapped,

  /// Transient crypto key
  required final pulumi.Input<GooglePrivacyDlpV2TransientCryptoKeyResponse>
  transient,

  /// Unwrapped crypto key
  required final pulumi.Input<GooglePrivacyDlpV2UnwrappedCryptoKeyResponse>
  unwrapped,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsWrapped':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2KmsWrappedCryptoKeyResponse,
            Map<String, dynamic>
          >(kmsWrapped, (value) => value.toMap()),
      'transient':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2TransientCryptoKeyResponse,
            Map<String, dynamic>
          >(transient, (value) => value.toMap()),
      'unwrapped':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2UnwrappedCryptoKeyResponse,
            Map<String, dynamic>
          >(unwrapped, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsWrapped: pulumi.decodeObjectInput(
        map['kmsWrapped'],
        GooglePrivacyDlpV2KmsWrappedCryptoKeyResponse.fromMap,
      ),
      transient: pulumi.decodeObjectInput(
        map['transient'],
        GooglePrivacyDlpV2TransientCryptoKeyResponse.fromMap,
      ),
      unwrapped: pulumi.decodeObjectInput(
        map['unwrapped'],
        GooglePrivacyDlpV2UnwrappedCryptoKeyResponse.fromMap,
      ),
    );
  }
}
