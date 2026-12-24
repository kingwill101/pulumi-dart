// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An object that represents a latitude/longitude pair. This is expressed as a pair of doubles to represent degrees latitude and degrees longitude. Unless specified otherwise, this object must conform to the WGS84 standard. Values must be within normalized ranges.
class const LatLngResponseJobsV4({
  /// The latitude in degrees. It must be in the range [-90.0, +90.0].
  required final pulumi.Input<double> latitude,

  /// The longitude in degrees. It must be in the range [-180.0, +180.0].
  required final pulumi.Input<double> longitude,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'latitude': latitude, 'longitude': longitude};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      latitude: pulumi.decodeInput(map['latitude'], pulumi.decodeNumber),
      longitude: pulumi.decodeInput(map['longitude'], pulumi.decodeNumber),
    );
  }
}
