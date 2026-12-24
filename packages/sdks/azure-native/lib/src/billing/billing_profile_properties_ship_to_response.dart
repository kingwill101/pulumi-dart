// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The default address where the products are shipped, or the services are being used. If a ship to is not specified for a product or a subscription, then this address will be used.
class const BillingProfilePropertiesShipToResponse({
  /// Address line 1.
  required final pulumi.Input<String> addressLine1,

  /// Address line 2.
  final pulumi.Input<String?>? addressLine2,

  /// Address line 3.
  final pulumi.Input<String?>? addressLine3,

  /// Address city.
  final pulumi.Input<String?>? city,

  /// Company name. Optional for MCA Individual (Pay-as-you-go).
  final pulumi.Input<String?>? companyName,

  /// Country code uses ISO 3166-1 Alpha-2 format.
  required final pulumi.Input<String> country,

  /// Address district.
  final pulumi.Input<String?>? district,

  /// Email address.
  final pulumi.Input<String?>? email,

  /// First name. Optional for MCA Enterprise.
  final pulumi.Input<String?>? firstName,

  /// Indicates if the address is incomplete.
  final pulumi.Input<bool?>? isValidAddress,

  /// Last name. Optional for MCA Enterprise.
  final pulumi.Input<String?>? lastName,

  /// Middle name.
  final pulumi.Input<String?>? middleName,

  /// Phone number.
  final pulumi.Input<String?>? phoneNumber,

  /// Postal code.
  final pulumi.Input<String?>? postalCode,

  /// Address region.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressLine1': addressLine1,
      'addressLine2': ?addressLine2,
      'addressLine3': ?addressLine3,
      'city': ?city,
      'companyName': ?companyName,
      'country': country,
      'district': ?district,
      'email': ?email,
      'firstName': ?firstName,
      'isValidAddress': ?isValidAddress,
      'lastName': ?lastName,
      'middleName': ?middleName,
      'phoneNumber': ?phoneNumber,
      'postalCode': ?postalCode,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressLine1: pulumi.decodeInput(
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
      country: pulumi.decodeInput(map['country'], pulumi.decodeString),
      district: pulumi.decodeOptionalInput(
        map['district'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      firstName: pulumi.decodeOptionalInput(
        map['firstName'],
        pulumi.decodeString,
      ),
      isValidAddress: pulumi.decodeOptionalInput(
        map['isValidAddress'],
        pulumi.decodeBool,
      ),
      lastName: pulumi.decodeOptionalInput(
        map['lastName'],
        pulumi.decodeString,
      ),
      middleName: pulumi.decodeOptionalInput(
        map['middleName'],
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
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
