// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProfileShippingAddress({
  /// The first line of a customer address.
  final pulumi.Input<String?>? address1,

  /// The second line of a customer address.
  final pulumi.Input<String?>? address2,

  /// The third line of a customer address.
  final pulumi.Input<String?>? address3,

  /// The fourth line of a customer address.
  final pulumi.Input<String?>? address4,

  /// The city in which a customer lives.
  final pulumi.Input<String?>? city,

  /// The country in which a customer lives.
  final pulumi.Input<String?>? country,

  /// The county in which a customer lives.
  final pulumi.Input<String?>? county,

  /// The postal code of a customer address.
  final pulumi.Input<String?>? postalCode,

  /// The province in which a customer lives.
  final pulumi.Input<String?>? province,

  /// The state in which a customer lives.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address1': ?address1,
      'address2': ?address2,
      'address3': ?address3,
      'address4': ?address4,
      'city': ?city,
      'country': ?country,
      'county': ?county,
      'postalCode': ?postalCode,
      'province': ?province,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address1: pulumi.decodeOptionalInput(
        map['address1'],
        pulumi.decodeString,
      ),
      address2: pulumi.decodeOptionalInput(
        map['address2'],
        pulumi.decodeString,
      ),
      address3: pulumi.decodeOptionalInput(
        map['address3'],
        pulumi.decodeString,
      ),
      address4: pulumi.decodeOptionalInput(
        map['address4'],
        pulumi.decodeString,
      ),
      city: pulumi.decodeOptionalInput(map['city'], pulumi.decodeString),
      country: pulumi.decodeOptionalInput(map['country'], pulumi.decodeString),
      county: pulumi.decodeOptionalInput(map['county'], pulumi.decodeString),
      postalCode: pulumi.decodeOptionalInput(
        map['postalCode'],
        pulumi.decodeString,
      ),
      province: pulumi.decodeOptionalInput(
        map['province'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
