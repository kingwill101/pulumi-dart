// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registration_contact_settings_registrant_contact_postal_address.dart';

class const RegistrationContactSettingsRegistrantContact({
  /// Required. Email address of the contact.
  required final pulumi.Input<String> email,

  /// Fax number of the contact in international format. For example, "+1-800-555-0123".
  final pulumi.Input<String?>? faxNumber,

  /// Required. Phone number of the contact in international format. For example, "+1-800-555-0123".
  required final pulumi.Input<String> phoneNumber,

  /// Required. Postal address of the contact.
  /// Structure is documented below.
  required final pulumi.Input<
    RegistrationContactSettingsRegistrantContactPostalAddress
  >
  postalAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'faxNumber': ?faxNumber,
      'phoneNumber': phoneNumber,
      'postalAddress':
          pulumi.Input.mapInputValue<
            RegistrationContactSettingsRegistrantContactPostalAddress,
            Map<String, dynamic>
          >(postalAddress, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      faxNumber: pulumi.decodeOptionalInput(
        map['faxNumber'],
        pulumi.decodeString,
      ),
      phoneNumber: pulumi.decodeInput(map['phoneNumber'], pulumi.decodeString),
      postalAddress: pulumi.decodeObjectInput(
        map['postalAddress'],
        RegistrationContactSettingsRegistrantContactPostalAddress.fromMap,
      ),
    );
  }
}
