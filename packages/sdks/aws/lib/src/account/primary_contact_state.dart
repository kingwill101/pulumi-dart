// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering PrimaryContact resources.
class const PrimaryContactState({
  /// The ID of the target account when managing member accounts. Will manage current user's account by default if omitted.
  final pulumi.Input<String?>? accountId,

  /// The first line of the primary contact address.
  final pulumi.Input<String?>? addressLine1,

  /// The second line of the primary contact address, if any.
  final pulumi.Input<String?>? addressLine2,

  /// The third line of the primary contact address, if any.
  final pulumi.Input<String?>? addressLine3,

  /// The city of the primary contact address.
  final pulumi.Input<String?>? city,

  /// The name of the company associated with the primary contact information, if any.
  final pulumi.Input<String?>? companyName,

  /// The ISO-3166 two-letter country code for the primary contact address.
  final pulumi.Input<String?>? countryCode,

  /// The district or county of the primary contact address, if any.
  final pulumi.Input<String?>? districtOrCounty,

  /// The full name of the primary contact address.
  final pulumi.Input<String?>? fullName,

  /// The phone number of the primary contact information. The number will be validated and, in some countries, checked for activation.
  final pulumi.Input<String?>? phoneNumber,

  /// The postal code of the primary contact address.
  final pulumi.Input<String?>? postalCode,

  /// The state or region of the primary contact address. This field is required in selected countries.
  final pulumi.Input<String?>? stateOrRegion,

  /// The URL of the website associated with the primary contact information, if any.
  final pulumi.Input<String?>? websiteUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'addressLine1': ?addressLine1,
      'addressLine2': ?addressLine2,
      'addressLine3': ?addressLine3,
      'city': ?city,
      'companyName': ?companyName,
      'countryCode': ?countryCode,
      'districtOrCounty': ?districtOrCounty,
      'fullName': ?fullName,
      'phoneNumber': ?phoneNumber,
      'postalCode': ?postalCode,
      'stateOrRegion': ?stateOrRegion,
      'websiteUrl': ?websiteUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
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
      companyName: pulumi.decodeOptionalInput(
        map['companyName'],
        pulumi.decodeString,
      ),
      countryCode: pulumi.decodeOptionalInput(
        map['countryCode'],
        pulumi.decodeString,
      ),
      districtOrCounty: pulumi.decodeOptionalInput(
        map['districtOrCounty'],
        pulumi.decodeString,
      ),
      fullName: pulumi.decodeOptionalInput(
        map['fullName'],
        pulumi.decodeString,
      ),
      phoneNumber: pulumi.decodeOptionalInput(
        map['phoneNumber'],
        pulumi.decodeString,
      ),
      postalCode: pulumi.decodeOptionalInput(
        map['postalCode'],
        pulumi.decodeString,
      ),
      stateOrRegion: pulumi.decodeOptionalInput(
        map['stateOrRegion'],
        pulumi.decodeString,
      ),
      websiteUrl: pulumi.decodeOptionalInput(
        map['websiteUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
