// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MagicTransitCf1SiteBodyLocation({
  /// Latitude of the CF1 Site.
  final pulumi.Input<double?>? lat,

  /// Longitude of the CF1 Site.
  final pulumi.Input<double?>? long,

  /// Name of nearest town, city, or village.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lat': ?lat, 'long': ?long, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lat: pulumi.decodeOptionalInput(map['lat'], pulumi.decodeNumber),
      long: pulumi.decodeOptionalInput(map['long'], pulumi.decodeNumber),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
