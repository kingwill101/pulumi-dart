// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MagicTransitSiteLocation({
  /// Latitude
  final pulumi.Input<String?>? lat,

  /// Longitude
  final pulumi.Input<String?>? lon,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lat': ?lat, 'lon': ?lon};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lat: pulumi.decodeOptionalInput(map['lat'], pulumi.decodeString),
      lon: pulumi.decodeOptionalInput(map['lon'], pulumi.decodeString),
    );
  }
}
