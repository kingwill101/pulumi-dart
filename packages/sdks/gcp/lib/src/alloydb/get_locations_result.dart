// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_locations_location.dart';

/// Result data returned by getLocations.
class const GetLocationsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Contains a list of `location`, which contains the details about a particular location.
  final List<GetLocationsLocation>? locations,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'locations': ?switch (locations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetLocationsLocation, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      locations: pulumi.decodeOptional(
        map['locations'],
        (value) => pulumi.decodeObjectList(value, GetLocationsLocation.fromMap),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
