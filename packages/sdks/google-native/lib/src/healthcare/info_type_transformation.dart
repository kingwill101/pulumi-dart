// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'character_mask_config.dart';
import 'crypto_hash_config.dart';
import 'date_shift_config.dart';

/// A transformation to apply to text that is identified as a specific info_type.
class const InfoTypeTransformation({
  /// Config for character mask.
  final pulumi.Input<CharacterMaskConfig?>? characterMaskConfig,

  /// Config for crypto hash.
  final pulumi.Input<CryptoHashConfig?>? cryptoHashConfig,

  /// Config for date shift.
  final pulumi.Input<DateShiftConfig?>? dateShiftConfig,

  /// InfoTypes to apply this transformation to. If this is not specified, the transformation applies to any info_type.
  final pulumi.Input<List<String>?>? infoTypes,

  /// Config for text redaction.
  final pulumi.Input<Map<String, dynamic>?>? redactConfig,

  /// Config for replace with InfoType.
  final pulumi.Input<Map<String, dynamic>?>? replaceWithInfoTypeConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'characterMaskConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CharacterMaskConfig,
            Map<String, dynamic>
          >(characterMaskConfig, (value) => value.toMap()),
      'cryptoHashConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CryptoHashConfig,
            Map<String, dynamic>
          >(cryptoHashConfig, (value) => value.toMap()),
      'dateShiftConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DateShiftConfig,
            Map<String, dynamic>
          >(dateShiftConfig, (value) => value.toMap()),
      'infoTypes': ?infoTypes,
      'redactConfig': ?redactConfig,
      'replaceWithInfoTypeConfig': ?replaceWithInfoTypeConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      characterMaskConfig: pulumi.decodeOptionalObjectInput(
        map['characterMaskConfig'],
        CharacterMaskConfig.fromMap,
      ),
      cryptoHashConfig: pulumi.decodeOptionalObjectInput(
        map['cryptoHashConfig'],
        CryptoHashConfig.fromMap,
      ),
      dateShiftConfig: pulumi.decodeOptionalObjectInput(
        map['dateShiftConfig'],
        DateShiftConfig.fromMap,
      ),
      infoTypes: pulumi.decodeOptionalInput(
        map['infoTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      redactConfig: pulumi.decodeOptionalInput(
        map['redactConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      replaceWithInfoTypeConfig: pulumi.decodeOptionalInput(
        map['replaceWithInfoTypeConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
