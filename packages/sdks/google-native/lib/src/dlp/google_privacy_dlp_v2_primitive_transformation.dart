// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_bucketing_config.dart';
import 'google_privacy_dlp_v2_character_mask_config.dart';
import 'google_privacy_dlp_v2_crypto_deterministic_config.dart';
import 'google_privacy_dlp_v2_crypto_hash_config.dart';
import 'google_privacy_dlp_v2_crypto_replace_ffx_fpe_config.dart';
import 'google_privacy_dlp_v2_date_shift_config.dart';
import 'google_privacy_dlp_v2_fixed_size_bucketing_config.dart';
import 'google_privacy_dlp_v2_replace_dictionary_config.dart';
import 'google_privacy_dlp_v2_replace_value_config.dart';
import 'google_privacy_dlp_v2_time_part_config.dart';

/// A rule for transforming a value.
class const GooglePrivacyDlpV2PrimitiveTransformation({
  /// Bucketing
  final pulumi.Input<GooglePrivacyDlpV2BucketingConfig?>? bucketingConfig,

  /// Mask
  final pulumi.Input<GooglePrivacyDlpV2CharacterMaskConfig?>?
  characterMaskConfig,

  /// Deterministic Crypto
  final pulumi.Input<GooglePrivacyDlpV2CryptoDeterministicConfig?>?
  cryptoDeterministicConfig,

  /// Crypto
  final pulumi.Input<GooglePrivacyDlpV2CryptoHashConfig?>? cryptoHashConfig,

  /// Ffx-Fpe
  final pulumi.Input<GooglePrivacyDlpV2CryptoReplaceFfxFpeConfig?>?
  cryptoReplaceFfxFpeConfig,

  /// Date Shift
  final pulumi.Input<GooglePrivacyDlpV2DateShiftConfig?>? dateShiftConfig,

  /// Fixed size bucketing
  final pulumi.Input<GooglePrivacyDlpV2FixedSizeBucketingConfig?>?
  fixedSizeBucketingConfig,

  /// Redact
  final pulumi.Input<Map<String, dynamic>?>? redactConfig,

  /// Replace with a specified value.
  final pulumi.Input<GooglePrivacyDlpV2ReplaceValueConfig?>? replaceConfig,

  /// Replace with a value randomly drawn (with replacement) from a dictionary.
  final pulumi.Input<GooglePrivacyDlpV2ReplaceDictionaryConfig?>?
  replaceDictionaryConfig,

  /// Replace with infotype
  final pulumi.Input<Map<String, dynamic>?>? replaceWithInfoTypeConfig,

  /// Time extraction
  final pulumi.Input<GooglePrivacyDlpV2TimePartConfig?>? timePartConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2BucketingConfig,
            Map<String, dynamic>
          >(bucketingConfig, (value) => value.toMap()),
      'characterMaskConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2CharacterMaskConfig,
            Map<String, dynamic>
          >(characterMaskConfig, (value) => value.toMap()),
      'cryptoDeterministicConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2CryptoDeterministicConfig,
            Map<String, dynamic>
          >(cryptoDeterministicConfig, (value) => value.toMap()),
      'cryptoHashConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2CryptoHashConfig,
            Map<String, dynamic>
          >(cryptoHashConfig, (value) => value.toMap()),
      'cryptoReplaceFfxFpeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2CryptoReplaceFfxFpeConfig,
            Map<String, dynamic>
          >(cryptoReplaceFfxFpeConfig, (value) => value.toMap()),
      'dateShiftConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2DateShiftConfig,
            Map<String, dynamic>
          >(dateShiftConfig, (value) => value.toMap()),
      'fixedSizeBucketingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2FixedSizeBucketingConfig,
            Map<String, dynamic>
          >(fixedSizeBucketingConfig, (value) => value.toMap()),
      'redactConfig': ?redactConfig,
      'replaceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2ReplaceValueConfig,
            Map<String, dynamic>
          >(replaceConfig, (value) => value.toMap()),
      'replaceDictionaryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2ReplaceDictionaryConfig,
            Map<String, dynamic>
          >(replaceDictionaryConfig, (value) => value.toMap()),
      'replaceWithInfoTypeConfig': ?replaceWithInfoTypeConfig,
      'timePartConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2TimePartConfig,
            Map<String, dynamic>
          >(timePartConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketingConfig: pulumi.decodeOptionalObjectInput(
        map['bucketingConfig'],
        GooglePrivacyDlpV2BucketingConfig.fromMap,
      ),
      characterMaskConfig: pulumi.decodeOptionalObjectInput(
        map['characterMaskConfig'],
        GooglePrivacyDlpV2CharacterMaskConfig.fromMap,
      ),
      cryptoDeterministicConfig: pulumi.decodeOptionalObjectInput(
        map['cryptoDeterministicConfig'],
        GooglePrivacyDlpV2CryptoDeterministicConfig.fromMap,
      ),
      cryptoHashConfig: pulumi.decodeOptionalObjectInput(
        map['cryptoHashConfig'],
        GooglePrivacyDlpV2CryptoHashConfig.fromMap,
      ),
      cryptoReplaceFfxFpeConfig: pulumi.decodeOptionalObjectInput(
        map['cryptoReplaceFfxFpeConfig'],
        GooglePrivacyDlpV2CryptoReplaceFfxFpeConfig.fromMap,
      ),
      dateShiftConfig: pulumi.decodeOptionalObjectInput(
        map['dateShiftConfig'],
        GooglePrivacyDlpV2DateShiftConfig.fromMap,
      ),
      fixedSizeBucketingConfig: pulumi.decodeOptionalObjectInput(
        map['fixedSizeBucketingConfig'],
        GooglePrivacyDlpV2FixedSizeBucketingConfig.fromMap,
      ),
      redactConfig: pulumi.decodeOptionalInput(
        map['redactConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      replaceConfig: pulumi.decodeOptionalObjectInput(
        map['replaceConfig'],
        GooglePrivacyDlpV2ReplaceValueConfig.fromMap,
      ),
      replaceDictionaryConfig: pulumi.decodeOptionalObjectInput(
        map['replaceDictionaryConfig'],
        GooglePrivacyDlpV2ReplaceDictionaryConfig.fromMap,
      ),
      replaceWithInfoTypeConfig: pulumi.decodeOptionalInput(
        map['replaceWithInfoTypeConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      timePartConfig: pulumi.decodeOptionalObjectInput(
        map['timePartConfig'],
        GooglePrivacyDlpV2TimePartConfig.fromMap,
      ),
    );
  }
}
