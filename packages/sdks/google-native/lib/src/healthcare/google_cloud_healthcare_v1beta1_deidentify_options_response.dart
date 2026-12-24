// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'character_mask_config_response_healthcare_v1beta1.dart';
import 'crypto_hash_config_response_healthcare_v1beta1.dart';
import 'date_shift_config_response_healthcare_v1beta1.dart';

/// Specifies additional options to apply to the base ProfileType.
class const GoogleCloudHealthcareV1beta1DeidentifyOptionsResponse({
  /// Character mask config for CharacterMaskField.
  required final pulumi.Input<CharacterMaskConfigResponseHealthcareV1beta1>
  characterMaskConfig,

  /// Configure contextual de-id.
  required final pulumi.Input<Map<String, dynamic>> contextualDeid,

  /// Crypto hash config for CharacterMaskField.
  required final pulumi.Input<CryptoHashConfigResponseHealthcareV1beta1>
  cryptoHashConfig,

  /// Date shifting config for CharacterMaskField.
  required final pulumi.Input<DateShiftConfigResponseHealthcareV1beta1>
  dateShiftConfig,

  /// Configure keeping extensions by default.
  required final pulumi.Input<Map<String, dynamic>> keepExtensions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'characterMaskConfig':
          pulumi.Input.mapInputValue<
            CharacterMaskConfigResponseHealthcareV1beta1,
            Map<String, dynamic>
          >(characterMaskConfig, (value) => value.toMap()),
      'contextualDeid': contextualDeid,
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
      'keepExtensions': keepExtensions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      characterMaskConfig: pulumi.decodeObjectInput(
        map['characterMaskConfig'],
        CharacterMaskConfigResponseHealthcareV1beta1.fromMap,
      ),
      contextualDeid: pulumi.decodeInput(
        map['contextualDeid'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cryptoHashConfig: pulumi.decodeObjectInput(
        map['cryptoHashConfig'],
        CryptoHashConfigResponseHealthcareV1beta1.fromMap,
      ),
      dateShiftConfig: pulumi.decodeObjectInput(
        map['dateShiftConfig'],
        DateShiftConfigResponseHealthcareV1beta1.fromMap,
      ),
      keepExtensions: pulumi.decodeInput(
        map['keepExtensions'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
