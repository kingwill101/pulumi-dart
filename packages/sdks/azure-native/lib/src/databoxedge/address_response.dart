// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The shipping address of the customer.
class const AddressResponse({
  /// The address line1.
  final pulumi.Input<String?>? addressLine1,

  /// The address line2.
  final pulumi.Input<String?>? addressLine2,

  /// The address line3.
  final pulumi.Input<String?>? addressLine3,

  /// The city name.
  final pulumi.Input<String?>? city,

  /// The country name.
  required final pulumi.Input<String> country,

  /// The postal code.
  final pulumi.Input<String?>? postalCode,

  /// The state name.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressLine1': ?addressLine1,
      'addressLine2': ?addressLine2,
      'addressLine3': ?addressLine3,
      'city': ?city,
      'country': country,
      'postalCode': ?postalCode,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressLine1: pulumi.decodeOptionalInput(
        map['addressLine1'],
        pulumi.decodeString,
      ),
      addressLine2: pulumi.decodeOptionalInput(
        map['addressLine2'],
        pulumi.decodeString,
      ),
      addressLine3: pulumi.decodeOptionalInput(
        map['addressLine3'],
        pulumi.decodeString,
      ),
      city: pulumi.decodeOptionalInput(map['city'], pulumi.decodeString),
      country: pulumi.decodeInput(map['country'], pulumi.decodeString),
      postalCode: pulumi.decodeOptionalInput(
        map['postalCode'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
