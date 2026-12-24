// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeviceLocation({
  /// Physical address.
  final pulumi.Input<String?>? address,

  /// Latitude.
  final pulumi.Input<String?>? latitude,

  /// Longitude.
  final pulumi.Input<String?>? longitude,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'latitude': ?latitude,
      'longitude': ?longitude,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      latitude: pulumi.decodeOptionalInput(
        map['latitude'],
        pulumi.decodeString,
      ),
      longitude: pulumi.decodeOptionalInput(
        map['longitude'],
        pulumi.decodeString,
      ),
    );
  }
}
