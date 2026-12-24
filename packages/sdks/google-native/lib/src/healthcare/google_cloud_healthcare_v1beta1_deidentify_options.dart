// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'character_mask_config_healthcare_v1beta1.dart';
import 'crypto_hash_config_healthcare_v1beta1.dart';
import 'date_shift_config_healthcare_v1beta1.dart';

/// Specifies additional options to apply to the base ProfileType.
class const GoogleCloudHealthcareV1beta1DeidentifyOptions({
  /// Character mask config for CharacterMaskField.
  final pulumi.Input<CharacterMaskConfigHealthcareV1beta1?>?
  characterMaskConfig,

  /// Configure contextual de-id.
  final pulumi.Input<Map<String, dynamic>?>? contextualDeid,

  /// Crypto hash config for CharacterMaskField.
  final pulumi.Input<CryptoHashConfigHealthcareV1beta1?>? cryptoHashConfig,

  /// Date shifting config for CharacterMaskField.
  final pulumi.Input<DateShiftConfigHealthcareV1beta1?>? dateShiftConfig,

  /// Configure keeping extensions by default.
  final pulumi.Input<Map<String, dynamic>?>? keepExtensions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'characterMaskConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CharacterMaskConfigHealthcareV1beta1,
            Map<String, dynamic>
          >(characterMaskConfig, (value) => value.toMap()),
      'contextualDeid': ?contextualDeid,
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
      'keepExtensions': ?keepExtensions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      characterMaskConfig: pulumi.decodeOptionalObjectInput(
        map['characterMaskConfig'],
        CharacterMaskConfigHealthcareV1beta1.fromMap,
      ),
      contextualDeid: pulumi.decodeOptionalInput(
        map['contextualDeid'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cryptoHashConfig: pulumi.decodeOptionalObjectInput(
        map['cryptoHashConfig'],
        CryptoHashConfigHealthcareV1beta1.fromMap,
      ),
      dateShiftConfig: pulumi.decodeOptionalObjectInput(
        map['dateShiftConfig'],
        DateShiftConfigHealthcareV1beta1.fromMap,
      ),
      keepExtensions: pulumi.decodeOptionalInput(
        map['keepExtensions'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
