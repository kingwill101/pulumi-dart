// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLocationData({
  /// The city or locality where the resource is located.
  required final pulumi.Input<String> city,

  /// The country or region where the resource is located.
  required final pulumi.Input<String> countryOrRegion,

  /// The district, state, or province where the resource is located.
  required final pulumi.Input<String> district,

  /// The name of this Azure Arc machine.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'city': city,
      'countryOrRegion': countryOrRegion,
      'district': district,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      city: pulumi.decodeInput(map['city'], pulumi.decodeString),
      countryOrRegion: pulumi.decodeInput(
        map['countryOrRegion'],
        pulumi.decodeString,
      ),
      district: pulumi.decodeInput(map['district'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
