// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_adbs_character_sets_character_set.dart';

/// Result data returned by getAdbsCharacterSets.
class const GetAdbsCharacterSetsResult({
  /// A `characterSets` block as defined below.
  final List<GetAdbsCharacterSetsCharacterSet>? characterSets,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'characterSets': ?switch (characterSets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAdbsCharacterSetsCharacterSet,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'location': ?location,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      characterSets: pulumi.decodeOptional(
        map['characterSets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAdbsCharacterSetsCharacterSet.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
    );
  }
}
