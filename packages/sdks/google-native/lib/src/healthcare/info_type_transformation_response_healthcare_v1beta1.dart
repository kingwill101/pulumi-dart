// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'character_mask_config_response_healthcare_v1beta1.dart';
import 'crypto_hash_config_response_healthcare_v1beta1.dart';
import 'date_shift_config_response_healthcare_v1beta1.dart';

/// A transformation to apply to text that is identified as a specific info_type.
class const InfoTypeTransformationResponseHealthcareV1beta1({
  /// Config for character mask.
  required final pulumi.Input<CharacterMaskConfigResponseHealthcareV1beta1>
  characterMaskConfig,

  /// Config for crypto hash.
  required final pulumi.Input<CryptoHashConfigResponseHealthcareV1beta1>
  cryptoHashConfig,

  /// Config for date shift.
  required final pulumi.Input<DateShiftConfigResponseHealthcareV1beta1>
  dateShiftConfig,

  /// `InfoTypes` to apply this transformation to. If this is not specified, this transformation becomes the default transformation, and is used for any `info_type` that is not specified in another transformation.
  required final pulumi.Input<List<String>> infoTypes,

  /// Config for text redaction.
  required final pulumi.Input<Map<String, dynamic>> redactConfig,

  /// Config for replace with InfoType.
  required final pulumi.Input<Map<String, dynamic>> replaceWithInfoTypeConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'characterMaskConfig':
          pulumi.Input.mapInputValue<
            CharacterMaskConfigResponseHealthcareV1beta1,
            Map<String, dynamic>
          >(characterMaskConfig, (value) => value.toMap()),
      'cryptoHashConfig':
          pulumi.Input.mapInputValue<
            CryptoHashConfigResponseHealthcareV1beta1,
            Map<String, dynamic>
          >(cryptoHashConfig, (value) => value.toMap()),
      'dateShiftConfig':
          pulumi.Input.mapInputValue<
            DateShiftConfigResponseHealthcareV1beta1,
            Map<String, dynamic>
          >(dateShiftConfig, (value) => value.toMap()),
      'infoTypes': infoTypes,
      'redactConfig': redactConfig,
      'replaceWithInfoTypeConfig': replaceWithInfoTypeConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      characterMaskConfig: pulumi.decodeObjectInput(
        map['characterMaskConfig'],
        CharacterMaskConfigResponseHealthcareV1beta1.fromMap,
      ),
      cryptoHashConfig: pulumi.decodeObjectInput(
        map['cryptoHashConfig'],
        CryptoHashConfigResponseHealthcareV1beta1.fromMap,
      ),
      dateShiftConfig: pulumi.decodeObjectInput(
        map['dateShiftConfig'],
        DateShiftConfigResponseHealthcareV1beta1.fromMap,
      ),
      infoTypes: pulumi.decodeInput(
        map['infoTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      redactConfig: pulumi.decodeInput(
        map['redactConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      replaceWithInfoTypeConfig: pulumi.decodeInput(
        map['replaceWithInfoTypeConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
