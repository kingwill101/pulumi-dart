// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dlp_proximity_validators_result_referenced_by.dart';
import 'get_zero_trust_dlp_proximity_validators_result_word.dart';

class const GetZeroTrustDlpProximityValidatorsResult({
  required final pulumi.Input<String> createdAt,
  required final pulumi.Input<String> id,

  /// A name for this validator, at most 50 characters.
  required final pulumi.Input<String> name,

  /// What currently uses a validator. Deleting a validator that is still in use returns `409`, so
  /// check this first.
  required final pulumi.Input<
    GetZeroTrustDlpProximityValidatorsResultReferencedBy
  >
  referencedBy,
  required final pulumi.Input<String> updatedAt,

  /// The words that raise confidence when found near a match.
  required final pulumi.Input<
    List<GetZeroTrustDlpProximityValidatorsResultWord>
  >
  words,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'id': id,
      'name': name,
      'referencedBy':
          pulumi.Input.mapInputValue<
            GetZeroTrustDlpProximityValidatorsResultReferencedBy,
            Map<String, dynamic>
          >(referencedBy, (value) => value.toMap()),
      'updatedAt': updatedAt,
      'words':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustDlpProximityValidatorsResultWord>,
            List<Map<String, dynamic>>
          >(
            words,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustDlpProximityValidatorsResultWord,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      referencedBy: pulumi.decodeObjectInput(
        map['referencedBy'],
        GetZeroTrustDlpProximityValidatorsResultReferencedBy.fromMap,
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      words: pulumi.decodeInput(
        map['words'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDlpProximityValidatorsResultWord.fromMap,
        ),
      ),
    );
  }
}
