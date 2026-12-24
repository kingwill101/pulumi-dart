// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMagicTransitCf1SitesResultLocation({
  /// Latitude of the CF1 Site.
  required final pulumi.Input<double> lat,

  /// Longitude of the CF1 Site.
  required final pulumi.Input<double> long,

  /// Name of nearest town, city, or village.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lat': lat, 'long': long, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lat: pulumi.decodeInput(map['lat'], pulumi.decodeNumber),
      long: pulumi.decodeInput(map['long'], pulumi.decodeNumber),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
