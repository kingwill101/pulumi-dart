// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_locations_location.dart';

/// Result data returned by getLocations.
class const GetLocationsResult({
  final List<String>? descriptions,

  /// The ID of this resource.
  final String? id,
  final List<String>? locationIds,
  final List<GetLocationsLocation>? locations,
  final List<String>? names,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'descriptions': ?descriptions,
      'id': ?id,
      'locationIds': ?locationIds,
      'locations': ?switch (locations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetLocationsLocation, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'names': ?names,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      descriptions: pulumi.decodeOptional(
        map['descriptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      locationIds: pulumi.decodeOptional(
        map['locationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      locations: pulumi.decodeOptional(
        map['locations'],
        (value) => pulumi.decodeObjectList(value, GetLocationsLocation.fromMap),
      ),
      names: pulumi.decodeOptional(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
