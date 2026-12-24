// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'character_mask_config_response.dart';
import 'crypto_hash_config_response.dart';
import 'date_shift_config_response.dart';

/// A transformation to apply to text that is identified as a specific info_type.
class const InfoTypeTransformationResponse({
  /// Config for character mask.
  required final pulumi.Input<CharacterMaskConfigResponse> characterMaskConfig,

  /// Config for crypto hash.
  required final pulumi.Input<CryptoHashConfigResponse> cryptoHashConfig,

  /// Config for date shift.
  required final pulumi.Input<DateShiftConfigResponse> dateShiftConfig,

  /// InfoTypes to apply this transformation to. If this is not specified, the transformation applies to any info_type.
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
            CharacterMaskConfigResponse,
            Map<String, dynamic>
          >(characterMaskConfig, (value) => value.toMap()),
      'cryptoHashConfig':
          pulumi.Input.mapInputValue<
            CryptoHashConfigResponse,
            Map<String, dynamic>
          >(cryptoHashConfig, (value) => value.toMap()),
      'dateShiftConfig':
          pulumi.Input.mapInputValue<
            DateShiftConfigResponse,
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
        CharacterMaskConfigResponse.fromMap,
      ),
      cryptoHashConfig: pulumi.decodeObjectInput(
        map['cryptoHashConfig'],
        CryptoHashConfigResponse.fromMap,
      ),
      dateShiftConfig: pulumi.decodeObjectInput(
        map['dateShiftConfig'],
        DateShiftConfigResponse.fromMap,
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
