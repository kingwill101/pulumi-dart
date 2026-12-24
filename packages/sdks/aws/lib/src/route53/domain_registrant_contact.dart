// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_registrant_contact_extra_param.dart';

class const DomainRegistrantContact({
  /// First line of the contact's address.
  final pulumi.Input<String?>? addressLine1,

  /// Second line of contact's address, if any.
  final pulumi.Input<String?>? addressLine2,

  /// The city of the contact's address.
  final pulumi.Input<String?>? city,

  /// Indicates whether the contact is a person, company, association, or public organization. See the [AWS API documentation](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_ContactDetail.html#Route53Domains-Type-domains_ContactDetail-ContactType) for valid values.
  final pulumi.Input<String?>? contactType,

  /// Code for the country of the contact's address. See the [AWS API documentation](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_ContactDetail.html#Route53Domains-Type-domains_ContactDetail-CountryCode) for valid values.
  final pulumi.Input<String?>? countryCode,

  /// Email address of the contact.
  final pulumi.Input<String?>? email,

  /// A list of name-value pairs for parameters required by certain top-level domains.
  final pulumi.Input<List<DomainRegistrantContactExtraParam>?>? extraParams,

  /// Fax number of the contact. Phone number must be specified in the format "+[country dialing code].[number including any area code]".
  final pulumi.Input<String?>? fax,

  /// First name of contact.
  final pulumi.Input<String?>? firstName,

  /// Last name of contact.
  final pulumi.Input<String?>? lastName,

  /// Name of the organization for contact types other than `PERSON`.
  final pulumi.Input<String?>? organizationName,

  /// The phone number of the contact. Phone number must be specified in the format "+[country dialing code].[number including any area code]".
  final pulumi.Input<String?>? phoneNumber,

  /// The state or province of the contact's city.
  final pulumi.Input<String?>? state,

  /// The zip or postal code of the contact's address.
  final pulumi.Input<String?>? zipCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressLine1': ?addressLine1,
      'addressLine2': ?addressLine2,
      'city': ?city,
      'contactType': ?contactType,
      'countryCode': ?countryCode,
      'email': ?email,
      'extraParams':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainRegistrantContactExtraParam>,
            List<Map<String, dynamic>>
          >(
            extraParams,
            (value) =>
                pulumi.Input.encodeList<
                  DomainRegistrantContactExtraParam,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fax': ?fax,
      'firstName': ?firstName,
      'lastName': ?lastName,
      'organizationName': ?organizationName,
      'phoneNumber': ?phoneNumber,
      'state': ?state,
      'zipCode': ?zipCode,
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
      city: pulumi.decodeOptionalInput(map['city'], pulumi.decodeString),
      contactType: pulumi.decodeOptionalInput(
        map['contactType'],
        pulumi.decodeString,
      ),
      countryCode: pulumi.decodeOptionalInput(
        map['countryCode'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      extraParams: pulumi.decodeOptionalInput(
        map['extraParams'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainRegistrantContactExtraParam.fromMap,
        ),
      ),
      fax: pulumi.decodeOptionalInput(map['fax'], pulumi.decodeString),
      firstName: pulumi.decodeOptionalInput(
        map['firstName'],
        pulumi.decodeString,
      ),
      lastName: pulumi.decodeOptionalInput(
        map['lastName'],
        pulumi.decodeString,
      ),
      organizationName: pulumi.decodeOptionalInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      phoneNumber: pulumi.decodeOptionalInput(
        map['phoneNumber'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      zipCode: pulumi.decodeOptionalInput(map['zipCode'], pulumi.decodeString),
    );
  }
}
