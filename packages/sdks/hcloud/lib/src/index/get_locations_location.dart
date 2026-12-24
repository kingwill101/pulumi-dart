// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLocationsLocation({
  /// Name of the closest city to the Location. City name and optionally state in short form.
  required final pulumi.Input<String> city,

  /// Country the Location resides in. ISO 3166-1 alpha-2 code of the country.
  required final pulumi.Input<String> country,

  /// Description of the Location.
  required final pulumi.Input<String> description,

  /// ID of the Location.
  required final pulumi.Input<int> id,

  /// Latitude of the city closest to the Location.
  required final pulumi.Input<double> latitude,

  /// Longitude of the city closest to the Location.
  required final pulumi.Input<double> longitude,

  /// Name of the Location.
  required final pulumi.Input<String> name,

  /// Name of the Network Zone this Location resides in.
  required final pulumi.Input<String> networkZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'city': city,
      'country': country,
      'description': description,
      'id': id,
      'latitude': latitude,
      'longitude': longitude,
      'name': name,
      'networkZone': networkZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      city: pulumi.decodeInput(map['city'], pulumi.decodeString),
      country: pulumi.decodeInput(map['country'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      latitude: pulumi.decodeInput(map['latitude'], pulumi.decodeNumber),
      longitude: pulumi.decodeInput(map['longitude'], pulumi.decodeNumber),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkZone: pulumi.decodeInput(map['networkZone'], pulumi.decodeString),
    );
  }
}
