// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dlp_proximity_validator_word.dart';

/// {@template pulumi_index_zero_trust_dlp_proximity_validator_zero_trust_dlp_proximity_validator_args_doc}
/// The set of arguments for ZeroTrustDlpProximityValidator.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_dlp_proximity_validator_zero_trust_dlp_proximity_validator_args_doc}
class const ZeroTrustDlpProximityValidatorArgs({
  required final pulumi.Input<String> accountId,

  /// A name for this validator, at most 50 characters.
  required final pulumi.Input<String> name,

  /// The words that raise confidence when found near a match, at most 100 per validator. Matching
  /// ignores case, so the list may not contain the same word twice with different capitalisation.
  /// Words are stored as sent.
  required final pulumi.Input<List<ZeroTrustDlpProximityValidatorWord>> words,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'name': name,
      'words':
          pulumi.Input.mapInputValue<
            List<ZeroTrustDlpProximityValidatorWord>,
            List<Map<String, dynamic>>
          >(
            words,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDlpProximityValidatorWord,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      words: pulumi.decodeInput(
        map['words'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDlpProximityValidatorWord.fromMap,
        ),
      ),
    );
  }
}
