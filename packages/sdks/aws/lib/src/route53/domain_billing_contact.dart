// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_billing_contact_extra_param.dart';

class const DomainBillingContact({
  /// First line of the contact's address.
  required final pulumi.Input<String> addressLine1,

  /// Second line of contact's address, if any.
  required final pulumi.Input<String> addressLine2,

  /// The city of the contact's address.
  required final pulumi.Input<String> city,

  /// Indicates whether the contact is a person, company, association, or public organization. See the [AWS API documentation](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_ContactDetail.html#Route53Domains-Type-domains_ContactDetail-ContactType) for valid values.
  required final pulumi.Input<String> contactType,

  /// Code for the country of the contact's address. See the [AWS API documentation](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_ContactDetail.html#Route53Domains-Type-domains_ContactDetail-CountryCode) for valid values.
  required final pulumi.Input<String> countryCode,

  /// Email address of the contact.
  required final pulumi.Input<String> email,

  /// A list of name-value pairs for parameters required by certain top-level domains.
  required final pulumi.Input<List<DomainBillingContactExtraParam>> extraParams,

  /// Fax number of the contact. Phone number must be specified in the format "+[country dialing code].[number including any area code]".
  required final pulumi.Input<String> fax,

  /// First name of contact.
  required final pulumi.Input<String> firstName,

  /// Last name of contact.
  required final pulumi.Input<String> lastName,

  /// Name of the organization for contact types other than `PERSON`.
  required final pulumi.Input<String> organizationName,

  /// The phone number of the contact. Phone number must be specified in the format "+[country dialing code].[number including any area code]".
  required final pulumi.Input<String> phoneNumber,

  /// The state or province of the contact's city.
  required final pulumi.Input<String> state,

  /// The zip or postal code of the contact's address.
  required final pulumi.Input<String> zipCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressLine1': addressLine1,
      'addressLine2': addressLine2,
      'city': city,
      'contactType': contactType,
      'countryCode': countryCode,
      'email': email,
      'extraParams':
          pulumi.Input.mapInputValue<
            List<DomainBillingContactExtraParam>,
            List<Map<String, dynamic>>
          >(
            extraParams,
            (value) =>
                pulumi.Input.encodeList<
                  DomainBillingContactExtraParam,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fax': fax,
      'firstName': firstName,
      'lastName': lastName,
      'organizationName': organizationName,
      'phoneNumber': phoneNumber,
      'state': state,
      'zipCode': zipCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressLine1: pulumi.decodeInput(
        map['addressLine1'],
        pulumi.decodeString,
      ),
      addressLine2: pulumi.decodeInput(
        map['addressLine2'],
        pulumi.decodeString,
      ),
      city: pulumi.decodeInput(map['city'], pulumi.decodeString),
      contactType: pulumi.decodeInput(map['contactType'], pulumi.decodeString),
      countryCode: pulumi.decodeInput(map['countryCode'], pulumi.decodeString),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      extraParams: pulumi.decodeInput(
        map['extraParams'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainBillingContactExtraParam.fromMap,
        ),
      ),
      fax: pulumi.decodeInput(map['fax'], pulumi.decodeString),
      firstName: pulumi.decodeInput(map['firstName'], pulumi.decodeString),
      lastName: pulumi.decodeInput(map['lastName'], pulumi.decodeString),
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      phoneNumber: pulumi.decodeInput(map['phoneNumber'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      zipCode: pulumi.decodeInput(map['zipCode'], pulumi.decodeString),
    );
  }
}
