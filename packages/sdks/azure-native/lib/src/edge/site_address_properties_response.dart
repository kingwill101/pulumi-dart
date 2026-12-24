// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Site address properties
class const SiteAddressPropertiesResponse({
  /// City of the address
  final pulumi.Input<String?>? city,

  /// Country of the address
  final pulumi.Input<String?>? country,

  /// Postal or ZIP code of the address
  final pulumi.Input<String?>? postalCode,

  /// State or province of the address
  final pulumi.Input<String?>? stateOrProvince,

  /// First line of the street address
  final pulumi.Input<String?>? streetAddress1,

  /// Second line of the street address
  final pulumi.Input<String?>? streetAddress2,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'city': ?city,
      'country': ?country,
      'postalCode': ?postalCode,
      'stateOrProvince': ?stateOrProvince,
      'streetAddress1': ?streetAddress1,
      'streetAddress2': ?streetAddress2,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      city: pulumi.decodeOptionalInput(map['city'], pulumi.decodeString),
      country: pulumi.decodeOptionalInput(map['country'], pulumi.decodeString),
      postalCode: pulumi.decodeOptionalInput(
        map['postalCode'],
        pulumi.decodeString,
      ),
      stateOrProvince: pulumi.decodeOptionalInput(
        map['stateOrProvince'],
        pulumi.decodeString,
      ),
      streetAddress1: pulumi.decodeOptionalInput(
        map['streetAddress1'],
        pulumi.decodeString,
      ),
      streetAddress2: pulumi.decodeOptionalInput(
        map['streetAddress2'],
        pulumi.decodeString,
      ),
    );
  }
}
