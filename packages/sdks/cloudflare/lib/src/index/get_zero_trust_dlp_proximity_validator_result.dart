// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dlp_proximity_validator_referenced_by.dart';
import 'get_zero_trust_dlp_proximity_validator_word.dart';

/// Result data returned by getZeroTrustDlpProximityValidator.
class const GetZeroTrustDlpProximityValidatorResult({
  final String? accountId,
  final String? createdAt,

  /// The ID of this resource.
  final String? id,

  /// A name for this validator, at most 50 characters.
  final String? name,

  /// What currently uses a validator. Deleting a validator that is still in use returns `409`, so
  /// check this first.
  final GetZeroTrustDlpProximityValidatorReferencedBy? referencedBy,
  final String? updatedAt,
  final String? validatorId,
  final List<GetZeroTrustDlpProximityValidatorWord>? words,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'id': ?id,
      'name': ?name,
      'referencedBy': ?referencedBy?.toMap(),
      'updatedAt': ?updatedAt,
      'validatorId': ?validatorId,
      'words': ?switch (words) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDlpProximityValidatorWord,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      referencedBy: pulumi.decodeNullableObject(
        map['referencedBy'],
        GetZeroTrustDlpProximityValidatorReferencedBy.fromMap,
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      validatorId: pulumi.decodeOptional(
        map['validatorId'],
        pulumi.decodeString,
      ),
      words: pulumi.decodeOptional(
        map['words'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDlpProximityValidatorWord.fromMap,
        ),
      ),
    );
  }
}
