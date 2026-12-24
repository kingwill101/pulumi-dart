// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserAddresses({
  /// The country that this address is in.
  final pulumi.Input<String?>? country,

  /// The name that is typically displayed when the address is shown for display.
  final pulumi.Input<String?>? formatted,

  /// The address locality.
  final pulumi.Input<String?>? locality,

  /// The postal code of the address.
  final pulumi.Input<String?>? postalCode,

  /// When `true`, this is the primary address associated with the user.
  final pulumi.Input<bool?>? primary,

  /// The region of the address.
  final pulumi.Input<String?>? region,

  /// The street of the address.
  final pulumi.Input<String?>? streetAddress,

  /// The type of address.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'country': ?country,
      'formatted': ?formatted,
      'locality': ?locality,
      'postalCode': ?postalCode,
      'primary': ?primary,
      'region': ?region,
      'streetAddress': ?streetAddress,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      country: pulumi.decodeOptionalInput(map['country'], pulumi.decodeString),
      formatted: pulumi.decodeOptionalInput(
        map['formatted'],
        pulumi.decodeString,
      ),
      locality: pulumi.decodeOptionalInput(
        map['locality'],
        pulumi.decodeString,
      ),
      postalCode: pulumi.decodeOptionalInput(
        map['postalCode'],
        pulumi.decodeString,
      ),
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeBool),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      streetAddress: pulumi.decodeOptionalInput(
        map['streetAddress'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
