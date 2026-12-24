// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_key_rings_key_ring.dart';

/// Result data returned by getKeyRings.
class const GetKeyRingsResult({
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of all the retrieved key rings from the provided location. This list is influenced by the provided filter argument.
  final List<GetKeyRingsKeyRing>? keyRings,
  final String? location,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'id': ?id,
      'keyRings': ?switch (keyRings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetKeyRingsKeyRing, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyRings: pulumi.decodeOptional(
        map['keyRings'],
        (value) => pulumi.decodeObjectList(value, GetKeyRingsKeyRing.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
