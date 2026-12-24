// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'postal_address_response_domains_v1alpha2.dart';

/// Details required for a contact associated with a `Registration`.
class const ContactResponseDomainsV1alpha2({
  /// Email address of the contact.
  required final pulumi.Input<String> email,

  /// Fax number of the contact in international format. For example, `"+1-800-555-0123"`.
  required final pulumi.Input<String> faxNumber,

  /// Phone number of the contact in international format. For example, `"+1-800-555-0123"`.
  required final pulumi.Input<String> phoneNumber,

  /// Postal address of the contact.
  required final pulumi.Input<PostalAddressResponseDomainsV1alpha2>
  postalAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'faxNumber': faxNumber,
      'phoneNumber': phoneNumber,
      'postalAddress':
          pulumi.Input.mapInputValue<
            PostalAddressResponseDomainsV1alpha2,
            Map<String, dynamic>
          >(postalAddress, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      faxNumber: pulumi.decodeInput(map['faxNumber'], pulumi.decodeString),
      phoneNumber: pulumi.decodeInput(map['phoneNumber'], pulumi.decodeString),
      postalAddress: pulumi.decodeObjectInput(
        map['postalAddress'],
        PostalAddressResponseDomainsV1alpha2.fromMap,
      ),
    );
  }
}
