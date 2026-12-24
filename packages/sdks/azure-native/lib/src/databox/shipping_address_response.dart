// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Shipping address where customer wishes to receive the device.
class ShippingAddressResponse {
  /// Type of address.
  final pulumi.Input<String?>? addressType;

  /// Name of the City.
  final pulumi.Input<String?>? city;

  /// Name of the company.
  final pulumi.Input<String?>? companyName;

  /// Name of the Country.
  final pulumi.Input<String> country;

  /// Postal code.
  final pulumi.Input<String?>? postalCode;

  /// Flag to indicate if customer has chosen to skip default address validation
  final pulumi.Input<bool?>? skipAddressValidation;

  /// Name of the State or Province.
  final pulumi.Input<String?>? stateOrProvince;

  /// Street Address line 1.
  final pulumi.Input<String> streetAddress1;

  /// Street Address line 2.
  final pulumi.Input<String?>? streetAddress2;

  /// Street Address line 3.
  final pulumi.Input<String?>? streetAddress3;

  /// Tax Identification Number
  final pulumi.Input<String?>? taxIdentificationNumber;

  /// Extended Zip Code.
  final pulumi.Input<String?>? zipExtendedCode;

  /// Creates a new [ShippingAddressResponse].
  /// [addressType] Type of address.
  /// [city] Name of the City.
  /// [companyName] Name of the company.
  /// [country] Name of the Country.
  /// [postalCode] Postal code.
  /// [skipAddressValidation] Flag to indicate if customer has chosen to skip default address validation
  /// [stateOrProvince] Name of the State or Province.
  /// [streetAddress1] Street Address line 1.
  /// [streetAddress2] Street Address line 2.
  /// [streetAddress3] Street Address line 3.
  /// [taxIdentificationNumber] Tax Identification Number
  /// [zipExtendedCode] Extended Zip Code.
  new({
    pulumi.Input<String?>? addressType,
    this.city,
    this.companyName,
    required this.country,
    this.postalCode,
    this.skipAddressValidation,
    this.stateOrProvince,
    required this.streetAddress1,
    this.streetAddress2,
    this.streetAddress3,
    this.taxIdentificationNumber,
    this.zipExtendedCode,
  }) : addressType = addressType ?? pulumi.Input.fromValue('None');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressType': ?addressType,
      'city': ?city,
      'companyName': ?companyName,
      'country': country,
      'postalCode': ?postalCode,
      'skipAddressValidation': ?skipAddressValidation,
      'stateOrProvince': ?stateOrProvince,
      'streetAddress1': streetAddress1,
      'streetAddress2': ?streetAddress2,
      'streetAddress3': ?streetAddress3,
      'taxIdentificationNumber': ?taxIdentificationNumber,
      'zipExtendedCode': ?zipExtendedCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressType: pulumi.decodeOptionalInput(
        map['addressType'],
        pulumi.decodeString,
      ),
      city: pulumi.decodeOptionalInput(map['city'], pulumi.decodeString),
      companyName: pulumi.decodeOptionalInput(
        map['companyName'],
        pulumi.decodeString,
      ),
      country: pulumi.decodeInput(map['country'], pulumi.decodeString),
      postalCode: pulumi.decodeOptionalInput(
        map['postalCode'],
        pulumi.decodeString,
      ),
      skipAddressValidation: pulumi.decodeOptionalInput(
        map['skipAddressValidation'],
        pulumi.decodeBool,
      ),
      stateOrProvince: pulumi.decodeOptionalInput(
        map['stateOrProvince'],
        pulumi.decodeString,
      ),
      streetAddress1: pulumi.decodeInput(
        map['streetAddress1'],
        pulumi.decodeString,
      ),
      streetAddress2: pulumi.decodeOptionalInput(
        map['streetAddress2'],
        pulumi.decodeString,
      ),
      streetAddress3: pulumi.decodeOptionalInput(
        map['streetAddress3'],
        pulumi.decodeString,
      ),
      taxIdentificationNumber: pulumi.decodeOptionalInput(
        map['taxIdentificationNumber'],
        pulumi.decodeString,
      ),
      zipExtendedCode: pulumi.decodeOptionalInput(
        map['zipExtendedCode'],
        pulumi.decodeString,
      ),
    );
  }
}
