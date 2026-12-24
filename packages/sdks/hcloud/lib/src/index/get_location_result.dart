// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getLocation.
class const GetLocationResult({
  /// Name of the closest city to the Location. City name and optionally state in short form.
  final String? city,

  /// Country the Location resides in. ISO 3166-1 alpha-2 code of the country.
  final String? country,

  /// Description of the Location.
  final String? description,

  /// ID of the Location.
  final int? id,

  /// Latitude of the city closest to the Location.
  final double? latitude,

  /// Longitude of the city closest to the Location.
  final double? longitude,

  /// Name of the Location.
  final String? name,

  /// Name of the Network Zone this Location resides in.
  final String? networkZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'city': ?city,
      'country': ?country,
      'description': ?description,
      'id': ?id,
      'latitude': ?latitude,
      'longitude': ?longitude,
      'name': ?name,
      'networkZone': ?networkZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      city: pulumi.decodeOptional(map['city'], pulumi.decodeString),
      country: pulumi.decodeOptional(map['country'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      latitude: pulumi.decodeOptional(map['latitude'], pulumi.decodeNumber),
      longitude: pulumi.decodeOptional(map['longitude'], pulumi.decodeNumber),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkZone: pulumi.decodeOptional(
        map['networkZone'],
        pulumi.decodeString,
      ),
    );
  }
}
