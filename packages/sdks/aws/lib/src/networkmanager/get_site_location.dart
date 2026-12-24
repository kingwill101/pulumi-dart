// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSiteLocation({
  /// Address of the location.
  required final pulumi.Input<String> address,

  /// Latitude of the location.
  required final pulumi.Input<String> latitude,

  /// Longitude of the location.
  required final pulumi.Input<String> longitude,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      latitude: pulumi.decodeInput(map['latitude'], pulumi.decodeString),
      longitude: pulumi.decodeInput(map['longitude'], pulumi.decodeString),
    );
  }
}
