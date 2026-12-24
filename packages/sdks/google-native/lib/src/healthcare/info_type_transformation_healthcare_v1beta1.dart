// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'character_mask_config_healthcare_v1beta1.dart';
import 'crypto_hash_config_healthcare_v1beta1.dart';
import 'date_shift_config_healthcare_v1beta1.dart';

/// A transformation to apply to text that is identified as a specific info_type.
class const InfoTypeTransformationHealthcareV1beta1({
  /// Config for character mask.
  final pulumi.Input<CharacterMaskConfigHealthcareV1beta1?>?
  characterMaskConfig,

  /// Config for crypto hash.
  final pulumi.Input<CryptoHashConfigHealthcareV1beta1?>? cryptoHashConfig,

  /// Config for date shift.
  final pulumi.Input<DateShiftConfigHealthcareV1beta1?>? dateShiftConfig,

  /// `InfoTypes` to apply this transformation to. If this is not specified, this transformation becomes the default transformation, and is used for any `info_type` that is not specified in another transformation.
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
            CharacterMaskConfigHealthcareV1beta1,
            Map<String, dynamic>
          >(characterMaskConfig, (value) => value.toMap()),
      'cryptoHashConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CryptoHashConfigHealthcareV1beta1,
            Map<String, dynamic>
          >(cryptoHashConfig, (value) => value.toMap()),
      'dateShiftConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DateShiftConfigHealthcareV1beta1,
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
        CharacterMaskConfigHealthcareV1beta1.fromMap,
      ),
      cryptoHashConfig: pulumi.decodeOptionalObjectInput(
        map['cryptoHashConfig'],
        CryptoHashConfigHealthcareV1beta1.fromMap,
      ),
      dateShiftConfig: pulumi.decodeOptionalObjectInput(
        map['dateShiftConfig'],
        DateShiftConfigHealthcareV1beta1.fromMap,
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
