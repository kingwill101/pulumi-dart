// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RecordsExclusiveResourceRecordSetGeoproximityLocationCoordinates({
  /// A coordinate of the north–south position of a geographic point on the surface of the Earth (`-90` - `90`).
  required final pulumi.Input<String> latitude,

  /// A coordinate of the east–west position of a geographic point on the surface of the Earth (`-180` - `180`).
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
