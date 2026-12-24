// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMagicTransitSitesResultLocation({
  /// Latitude
  required final pulumi.Input<String> lat,

  /// Longitude
  required final pulumi.Input<String> lon,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lat': lat, 'lon': lon};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lat: pulumi.decodeInput(map['lat'], pulumi.decodeString),
      lon: pulumi.decodeInput(map['lon'], pulumi.decodeString),
    );
  }
}
