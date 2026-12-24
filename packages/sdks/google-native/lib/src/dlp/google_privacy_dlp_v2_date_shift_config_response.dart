// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_crypto_key_response.dart';
import 'google_privacy_dlp_v2_field_id_response.dart';

/// Shifts dates by random number of days, with option to be consistent for the same context. See https://cloud.google.com/dlp/docs/concepts-date-shifting to learn more.
class const GooglePrivacyDlpV2DateShiftConfigResponse({
  /// Points to the field that contains the context, for example, an entity id. If set, must also set cryptoKey. If set, shift will be consistent for the given context.
  required final pulumi.Input<GooglePrivacyDlpV2FieldIdResponse> context,

  /// Causes the shift to be computed based on this key and the context. This results in the same shift for the same context and crypto_key. If set, must also set context. Can only be applied to table items.
  required final pulumi.Input<GooglePrivacyDlpV2CryptoKeyResponse> cryptoKey,

  /// For example, -5 means shift date to at most 5 days back in the past.
  required final pulumi.Input<int> lowerBoundDays,

  /// Range of shift in days. Actual shift will be selected at random within this range (inclusive ends). Negative means shift to earlier in time. Must not be more than 365250 days (1000 years) each direction. For example, 3 means shift date to at most 3 days into the future.
  required final pulumi.Input<int> upperBoundDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'context':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2FieldIdResponse,
            Map<String, dynamic>
          >(context, (value) => value.toMap()),
      'cryptoKey':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2CryptoKeyResponse,
            Map<String, dynamic>
          >(cryptoKey, (value) => value.toMap()),
      'lowerBoundDays': lowerBoundDays,
      'upperBoundDays': upperBoundDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      context: pulumi.decodeObjectInput(
        map['context'],
        GooglePrivacyDlpV2FieldIdResponse.fromMap,
      ),
      cryptoKey: pulumi.decodeObjectInput(
        map['cryptoKey'],
        GooglePrivacyDlpV2CryptoKeyResponse.fromMap,
      ),
      lowerBoundDays: pulumi.decodeInput(
        map['lowerBoundDays'],
        pulumi.decodeInt,
      ),
      upperBoundDays: pulumi.decodeInput(
        map['upperBoundDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
