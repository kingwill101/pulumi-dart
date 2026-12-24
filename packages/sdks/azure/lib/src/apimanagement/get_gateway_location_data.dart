// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGatewayLocationData({
  /// The city or locality where the resource is located.
  required final pulumi.Input<String> city,

  /// The district, state, or province where the resource is located.
  required final pulumi.Input<String> district,

  /// The name of the API Management Gateway.
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'city': city,
      'district': district,
      'name': name,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      city: pulumi.decodeInput(map['city'], pulumi.decodeString),
      district: pulumi.decodeInput(map['district'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
