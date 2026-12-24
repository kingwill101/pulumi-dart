// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_location_zone_mapping.dart';

/// Result data returned by getLocation.
class const GetLocationResult({
  /// The display name of the location.
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,

  /// A `zoneMappings` block as defined below.
  final List<GetLocationZoneMapping>? zoneMappings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'id': ?id,
      'location': ?location,
      'zoneMappings': ?switch (zoneMappings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetLocationZoneMapping, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      zoneMappings: pulumi.decodeOptional(
        map['zoneMappings'],
        (value) =>
            pulumi.decodeObjectList(value, GetLocationZoneMapping.fromMap),
      ),
    );
  }
}
