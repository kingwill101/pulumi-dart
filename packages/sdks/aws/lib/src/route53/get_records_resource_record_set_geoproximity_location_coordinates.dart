// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRecordsResourceRecordSetGeoproximityLocationCoordinates({
  /// Latitude.
  required final pulumi.Input<String> latitude,

  /// Longitude.
  required final pulumi.Input<String> longitude,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'latitude': latitude, 'longitude': longitude};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      latitude: pulumi.decodeInput(map['latitude'], pulumi.decodeString),
      longitude: pulumi.decodeInput(map['longitude'], pulumi.decodeString),
    );
  }
}
