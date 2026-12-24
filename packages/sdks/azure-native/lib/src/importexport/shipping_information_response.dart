// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains information about the Microsoft datacenter to which the drives should be shipped.
class const ShippingInformationResponse({
  /// Additional shipping information for customer, specific to datacenter to which customer should send their disks.
  required final pulumi.Input<String> additionalInformation,

  /// The city name to use when returning the drives.
  final pulumi.Input<String?>? city,

  /// The country or region to use when returning the drives.
  final pulumi.Input<String?>? countryOrRegion,

  /// Phone number of the recipient of the returned drives.
  final pulumi.Input<String?>? phone,

  /// The postal code to use when returning the drives.
  final pulumi.Input<String?>? postalCode,

  /// The name of the recipient who will receive the hard drives when they are returned.
  final pulumi.Input<String?>? recipientName,

  /// The state or province to use when returning the drives.
  final pulumi.Input<String?>? stateOrProvince,

  /// The first line of the street address to use when returning the drives.
  final pulumi.Input<String?>? streetAddress1,

  /// The second line of the street address to use when returning the drives.
  final pulumi.Input<String?>? streetAddress2,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalInformation': additionalInformation,
      'city': ?city,
      'countryOrRegion': ?countryOrRegion,
      'phone': ?phone,
      'postalCode': ?postalCode,
      'recipientName': ?recipientName,
      'stateOrProvince': ?stateOrProvince,
      'streetAddress1': ?streetAddress1,
      'streetAddress2': ?streetAddress2,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalInformation: pulumi.decodeInput(
        map['additionalInformation'],
        pulumi.decodeString,
      ),
      city: pulumi.decodeOptionalInput(map['city'], pulumi.decodeString),
      countryOrRegion: pulumi.decodeOptionalInput(
        map['countryOrRegion'],
        pulumi.decodeString,
      ),
      phone: pulumi.decodeOptionalInput(map['phone'], pulumi.decodeString),
      postalCode: pulumi.decodeOptionalInput(
        map['postalCode'],
        pulumi.decodeString,
      ),
      recipientName: pulumi.decodeOptionalInput(
        map['recipientName'],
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
