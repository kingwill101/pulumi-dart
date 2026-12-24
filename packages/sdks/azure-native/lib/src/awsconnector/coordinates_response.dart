// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Coordinates
class const CoordinatesResponse({
  /// &lt;p&gt; Specifies a coordinate of the north–south position of a geographic point on the surface of the Earth (-90 - 90). &lt;/p&gt;
  final pulumi.Input<String?>? latitude,

  /// &lt;p&gt; Specifies a coordinate of the east–west position of a geographic point on the surface of the Earth (-180 - 180). &lt;/p&gt;
  final pulumi.Input<String?>? longitude,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'latitude': ?latitude, 'longitude': ?longitude};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
