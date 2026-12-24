// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getExtendedLocations.
class const GetExtendedLocationsResult({
  /// The available extended locations for the Azure Location.
  final List<String>? extendedLocations,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedLocations': ?extendedLocations,
      'id': ?id,
      'location': ?location,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedLocations: pulumi.decodeOptional(
        map['extendedLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
    );
  }
}
