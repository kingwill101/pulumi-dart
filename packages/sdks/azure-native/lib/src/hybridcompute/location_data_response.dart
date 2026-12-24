// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata pertaining to the geographic location of the resource.
class const LocationDataResponse({
  /// The city or locality where the resource is located.
  final pulumi.Input<String?>? city,

  /// The country or region where the resource is located
  final pulumi.Input<String?>? countryOrRegion,

  /// The district, state, or province where the resource is located.
  final pulumi.Input<String?>? district,

  /// A canonical name for the geographic or physical location.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'city': ?city,
      'countryOrRegion': ?countryOrRegion,
      'district': ?district,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      city: pulumi.decodeOptionalInput(map['city'], pulumi.decodeString),
      countryOrRegion: pulumi.decodeOptionalInput(
        map['countryOrRegion'],
        pulumi.decodeString,
      ),
      district: pulumi.decodeOptionalInput(
        map['district'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
