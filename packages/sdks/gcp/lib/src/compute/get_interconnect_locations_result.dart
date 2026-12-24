// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_interconnect_locations_location.dart';

/// Result data returned by getInterconnectLocations.
class const GetInterconnectLocationsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of interconnect locations. Each location will have the following attributes:
  final List<GetInterconnectLocationsLocation>? locations,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'locations': ?switch (locations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInterconnectLocationsLocation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      locations: pulumi.decodeOptional(
        map['locations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInterconnectLocationsLocation.fromMap,
        ),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
