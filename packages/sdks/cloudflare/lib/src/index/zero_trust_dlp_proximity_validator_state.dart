// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dlp_proximity_validator_referenced_by.dart';
import 'zero_trust_dlp_proximity_validator_word.dart';

/// Input properties used for looking up and filtering ZeroTrustDlpProximityValidator resources.
class const ZeroTrustDlpProximityValidatorState({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdAt,

  /// A name for this validator, at most 50 characters.
  final pulumi.Input<String?>? name,

  /// What currently uses a validator. Deleting a validator that is still in use returns `409`, so
  /// check this first.
  ///
  /// Read-only. A validator is attached or detached by updating the detection entry that uses it, not
  /// by writing this back.
  final pulumi.Input<ZeroTrustDlpProximityValidatorReferencedBy?>? referencedBy,
  final pulumi.Input<String?>? updatedAt,

  /// The words that raise confidence when found near a match, at most 100 per validator. Matching
  /// ignores case, so the list may not contain the same word twice with different capitalisation.
  /// Words are stored as sent.
  final pulumi.Input<List<ZeroTrustDlpProximityValidatorWord>?>? words,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'name': ?name,
      'referencedBy':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDlpProximityValidatorReferencedBy,
            Map<String, dynamic>
          >(referencedBy, (value) => value.toMap()),
      'updatedAt': ?updatedAt,
      'words':
          ?pulumi.Input.mapOptionalInputValue<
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
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      referencedBy: pulumi.decodeOptionalObjectInput(
        map['referencedBy'],
        ZeroTrustDlpProximityValidatorReferencedBy.fromMap,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      words: pulumi.decodeOptionalInput(
        map['words'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDlpProximityValidatorWord.fromMap,
        ),
      ),
    );
  }
}
