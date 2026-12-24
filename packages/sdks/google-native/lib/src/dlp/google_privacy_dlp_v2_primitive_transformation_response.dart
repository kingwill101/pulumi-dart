// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_bucketing_config_response.dart';
import 'google_privacy_dlp_v2_character_mask_config_response.dart';
import 'google_privacy_dlp_v2_crypto_deterministic_config_response.dart';
import 'google_privacy_dlp_v2_crypto_hash_config_response.dart';
import 'google_privacy_dlp_v2_crypto_replace_ffx_fpe_config_response.dart';
import 'google_privacy_dlp_v2_date_shift_config_response.dart';
import 'google_privacy_dlp_v2_fixed_size_bucketing_config_response.dart';
import 'google_privacy_dlp_v2_replace_dictionary_config_response.dart';
import 'google_privacy_dlp_v2_replace_value_config_response.dart';
import 'google_privacy_dlp_v2_time_part_config_response.dart';

/// A rule for transforming a value.
class const GooglePrivacyDlpV2PrimitiveTransformationResponse({
  /// Bucketing
  required final pulumi.Input<GooglePrivacyDlpV2BucketingConfigResponse>
  bucketingConfig,

  /// Mask
  required final pulumi.Input<GooglePrivacyDlpV2CharacterMaskConfigResponse>
  characterMaskConfig,

  /// Deterministic Crypto
  required final pulumi.Input<
    GooglePrivacyDlpV2CryptoDeterministicConfigResponse
  >
  cryptoDeterministicConfig,

  /// Crypto
  required final pulumi.Input<GooglePrivacyDlpV2CryptoHashConfigResponse>
  cryptoHashConfig,

  /// Ffx-Fpe
  required final pulumi.Input<
    GooglePrivacyDlpV2CryptoReplaceFfxFpeConfigResponse
  >
  cryptoReplaceFfxFpeConfig,

  /// Date Shift
  required final pulumi.Input<GooglePrivacyDlpV2DateShiftConfigResponse>
  dateShiftConfig,

  /// Fixed size bucketing
  required final pulumi.Input<
    GooglePrivacyDlpV2FixedSizeBucketingConfigResponse
  >
  fixedSizeBucketingConfig,

  /// Redact
  required final pulumi.Input<Map<String, dynamic>> redactConfig,

  /// Replace with a specified value.
  required final pulumi.Input<GooglePrivacyDlpV2ReplaceValueConfigResponse>
  replaceConfig,

  /// Replace with a value randomly drawn (with replacement) from a dictionary.
  required final pulumi.Input<GooglePrivacyDlpV2ReplaceDictionaryConfigResponse>
  replaceDictionaryConfig,

  /// Replace with infotype
  required final pulumi.Input<Map<String, dynamic>> replaceWithInfoTypeConfig,

  /// Time extraction
  required final pulumi.Input<GooglePrivacyDlpV2TimePartConfigResponse>
  timePartConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketingConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2BucketingConfigResponse,
            Map<String, dynamic>
          >(bucketingConfig, (value) => value.toMap()),
      'characterMaskConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2CharacterMaskConfigResponse,
            Map<String, dynamic>
          >(characterMaskConfig, (value) => value.toMap()),
      'cryptoDeterministicConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2CryptoDeterministicConfigResponse,
            Map<String, dynamic>
          >(cryptoDeterministicConfig, (value) => value.toMap()),
      'cryptoHashConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2CryptoHashConfigResponse,
            Map<String, dynamic>
          >(cryptoHashConfig, (value) => value.toMap()),
      'cryptoReplaceFfxFpeConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2CryptoReplaceFfxFpeConfigResponse,
            Map<String, dynamic>
          >(cryptoReplaceFfxFpeConfig, (value) => value.toMap()),
      'dateShiftConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2DateShiftConfigResponse,
            Map<String, dynamic>
          >(dateShiftConfig, (value) => value.toMap()),
      'fixedSizeBucketingConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2FixedSizeBucketingConfigResponse,
            Map<String, dynamic>
          >(fixedSizeBucketingConfig, (value) => value.toMap()),
      'redactConfig': redactConfig,
      'replaceConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2ReplaceValueConfigResponse,
            Map<String, dynamic>
          >(replaceConfig, (value) => value.toMap()),
      'replaceDictionaryConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2ReplaceDictionaryConfigResponse,
            Map<String, dynamic>
          >(replaceDictionaryConfig, (value) => value.toMap()),
      'replaceWithInfoTypeConfig': replaceWithInfoTypeConfig,
      'timePartConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2TimePartConfigResponse,
            Map<String, dynamic>
          >(timePartConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketingConfig: pulumi.decodeObjectInput(
        map['bucketingConfig'],
        GooglePrivacyDlpV2BucketingConfigResponse.fromMap,
      ),
      characterMaskConfig: pulumi.decodeObjectInput(
        map['characterMaskConfig'],
        GooglePrivacyDlpV2CharacterMaskConfigResponse.fromMap,
      ),
      cryptoDeterministicConfig: pulumi.decodeObjectInput(
        map['cryptoDeterministicConfig'],
        GooglePrivacyDlpV2CryptoDeterministicConfigResponse.fromMap,
      ),
      cryptoHashConfig: pulumi.decodeObjectInput(
        map['cryptoHashConfig'],
        GooglePrivacyDlpV2CryptoHashConfigResponse.fromMap,
      ),
      cryptoReplaceFfxFpeConfig: pulumi.decodeObjectInput(
        map['cryptoReplaceFfxFpeConfig'],
        GooglePrivacyDlpV2CryptoReplaceFfxFpeConfigResponse.fromMap,
      ),
      dateShiftConfig: pulumi.decodeObjectInput(
        map['dateShiftConfig'],
        GooglePrivacyDlpV2DateShiftConfigResponse.fromMap,
      ),
      fixedSizeBucketingConfig: pulumi.decodeObjectInput(
        map['fixedSizeBucketingConfig'],
        GooglePrivacyDlpV2FixedSizeBucketingConfigResponse.fromMap,
      ),
      redactConfig: pulumi.decodeInput(
        map['redactConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      replaceConfig: pulumi.decodeObjectInput(
        map['replaceConfig'],
        GooglePrivacyDlpV2ReplaceValueConfigResponse.fromMap,
      ),
      replaceDictionaryConfig: pulumi.decodeObjectInput(
        map['replaceDictionaryConfig'],
        GooglePrivacyDlpV2ReplaceDictionaryConfigResponse.fromMap,
      ),
      replaceWithInfoTypeConfig: pulumi.decodeInput(
        map['replaceWithInfoTypeConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      timePartConfig: pulumi.decodeObjectInput(
        map['timePartConfig'],
        GooglePrivacyDlpV2TimePartConfigResponse.fromMap,
      ),
    );
  }
}
