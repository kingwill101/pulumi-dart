// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GatewayLocationData({
  /// The city or locality where the resource is located.
  final pulumi.Input<String?>? city,

  /// The district, state, or province where the resource is located.
  final pulumi.Input<String?>? district,

  /// A canonical name for the geographic or physical location.
  required final pulumi.Input<String> name,

  /// The country or region where the resource is located.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'city': ?city,
      'district': ?district,
      'name': name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      city: pulumi.decodeOptionalInput(map['city'], pulumi.decodeString),
      district: pulumi.decodeOptionalInput(
        map['district'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
