// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_slot_type_enumeration_value.dart';

/// Result data returned by getSlotType.
class const GetSlotTypeResult({
  /// Checksum identifying the version of the slot type that was created. The checksum is
  /// not included as an argument because the resource will add it automatically when updating the slot type.
  final String? checksum,

  /// Date when the slot type version was created.
  final String? createdDate,

  /// Description of the slot type.
  final String? description,

  /// Set of EnumerationValue objects that defines the values that
  /// the slot type can take. Each value can have a set of synonyms, which are additional values that help
  /// train the machine learning model about the values that it resolves for a slot.
  final List<GetSlotTypeEnumerationValue>? enumerationValues,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Date when the $LATEST version of this slot type was updated.
  final String? lastUpdatedDate,

  /// Name of the slot type. The name is not case sensitive.
  final String? name,
  final String? region,

  /// Determines the slot resolution strategy that Amazon Lex
  /// uses to return slot type values. `ORIGINAL_VALUE` returns the value entered by the user if the user
  /// value is similar to the slot value. `TOP_RESOLUTION` returns the first value in the resolution list
  /// if there is a resolution list for the slot, otherwise null is returned.
  final String? valueSelectionStrategy,

  /// Version of the slot type.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checksum': ?checksum,
      'createdDate': ?createdDate,
      'description': ?description,
      'enumerationValues': ?switch (enumerationValues) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSlotTypeEnumerationValue,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'lastUpdatedDate': ?lastUpdatedDate,
      'name': ?name,
      'region': ?region,
      'valueSelectionStrategy': ?valueSelectionStrategy,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checksum: pulumi.decodeOptional(map['checksum'], pulumi.decodeString),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enumerationValues: pulumi.decodeOptional(
        map['enumerationValues'],
        (value) =>
            pulumi.decodeObjectList(value, GetSlotTypeEnumerationValue.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastUpdatedDate: pulumi.decodeOptional(
        map['lastUpdatedDate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      valueSelectionStrategy: pulumi.decodeOptional(
        map['valueSelectionStrategy'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
