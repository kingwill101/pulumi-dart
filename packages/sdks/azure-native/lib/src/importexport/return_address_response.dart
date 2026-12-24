// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the return address information for the job.
class const ReturnAddressResponse({
  /// The city name to use when returning the drives.
  required final pulumi.Input<String> city,

  /// The country or region to use when returning the drives.
  required final pulumi.Input<String> countryOrRegion,

  /// Email address of the recipient of the returned drives.
  required final pulumi.Input<String> email,

  /// Phone number of the recipient of the returned drives.
  required final pulumi.Input<String> phone,

  /// The postal code to use when returning the drives.
  required final pulumi.Input<String> postalCode,

  /// The name of the recipient who will receive the hard drives when they are returned.
  required final pulumi.Input<String> recipientName,

  /// The state or province to use when returning the drives.
  final pulumi.Input<String?>? stateOrProvince,

  /// The first line of the street address to use when returning the drives.
  required final pulumi.Input<String> streetAddress1,

  /// The second line of the street address to use when returning the drives.
  final pulumi.Input<String?>? streetAddress2,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'city': city,
      'countryOrRegion': countryOrRegion,
      'email': email,
      'phone': phone,
      'postalCode': postalCode,
      'recipientName': recipientName,
      'stateOrProvince': ?stateOrProvince,
      'streetAddress1': streetAddress1,
      'streetAddress2': ?streetAddress2,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      city: pulumi.decodeInput(map['city'], pulumi.decodeString),
      countryOrRegion: pulumi.decodeInput(
        map['countryOrRegion'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      phone: pulumi.decodeInput(map['phone'], pulumi.decodeString),
      postalCode: pulumi.decodeInput(map['postalCode'], pulumi.decodeString),
      recipientName: pulumi.decodeInput(
        map['recipientName'],
        pulumi.decodeString,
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
    );
  }
}
