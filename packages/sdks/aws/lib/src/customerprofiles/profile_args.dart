// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'profile_address.dart';
import 'profile_billing_address.dart';
import 'profile_mailing_address.dart';
import 'profile_shipping_address.dart';

/// {@template pulumi_customerprofiles_profile_profile_args_doc}
/// The set of arguments for Profile.
/// {@endtemplate}
/// {@macro pulumi_customerprofiles_profile_profile_args_doc}
class const ProfileArgs({
  /// A unique account number that you have given to the customer.
  final pulumi.Input<String?>? accountNumber,

  /// Any additional information relevant to the customer’s profile.
  final pulumi.Input<String?>? additionalInformation,

  /// A block that specifies a generic address associated with the customer that is not mailing, shipping, or billing. Documented below.
  final pulumi.Input<ProfileAddress?>? address,

  /// A key value pair of attributes of a customer profile.
  final pulumi.Input<Map<String, String>?>? attributes,

  /// A block that specifies the customer’s billing address. Documented below.
  final pulumi.Input<ProfileBillingAddress?>? billingAddress,

  /// The customer’s birth date.
  final pulumi.Input<String?>? birthDate,

  /// The customer’s business email address.
  final pulumi.Input<String?>? businessEmailAddress,

  /// The name of the customer’s business.
  final pulumi.Input<String?>? businessName,

  /// The customer’s business phone number.
  final pulumi.Input<String?>? businessPhoneNumber,

  /// The name of your Customer Profile domain. It must be unique for your AWS account.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> domainName,

  /// The customer’s email address, which has not been specified as a personal or business address.
  final pulumi.Input<String?>? emailAddress,

  /// The customer’s first name.
  final pulumi.Input<String?>? firstName,

  /// The gender with which the customer identifies.
  final pulumi.Input<String?>? genderString,

  /// The customer’s home phone number.
  final pulumi.Input<String?>? homePhoneNumber,

  /// The customer’s last name.
  final pulumi.Input<String?>? lastName,

  /// A block that specifies the customer’s mailing address. Documented below.
  final pulumi.Input<ProfileMailingAddress?>? mailingAddress,

  /// The customer’s middle name.
  final pulumi.Input<String?>? middleName,

  /// The customer’s mobile phone number.
  final pulumi.Input<String?>? mobilePhoneNumber,

  /// The type of profile used to describe the customer.
  final pulumi.Input<String?>? partyTypeString,

  /// The customer’s personal email address.
  final pulumi.Input<String?>? personalEmailAddress,

  /// The customer’s phone number, which has not been specified as a mobile, home, or business number.
  final pulumi.Input<String?>? phoneNumber,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A block that specifies the customer’s shipping address. Documented below.
  final pulumi.Input<ProfileShippingAddress?>? shippingAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountNumber': ?accountNumber,
      'additionalInformation': ?additionalInformation,
      'address':
          ?pulumi.Input.mapOptionalInputValue<
            ProfileAddress,
            Map<String, dynamic>
          >(address, (value) => value.toMap()),
      'attributes': ?attributes,
      'billingAddress':
          ?pulumi.Input.mapOptionalInputValue<
            ProfileBillingAddress,
            Map<String, dynamic>
          >(billingAddress, (value) => value.toMap()),
      'birthDate': ?birthDate,
      'businessEmailAddress': ?businessEmailAddress,
      'businessName': ?businessName,
      'businessPhoneNumber': ?businessPhoneNumber,
      'domainName': domainName,
      'emailAddress': ?emailAddress,
      'firstName': ?firstName,
      'genderString': ?genderString,
      'homePhoneNumber': ?homePhoneNumber,
      'lastName': ?lastName,
      'mailingAddress':
          ?pulumi.Input.mapOptionalInputValue<
            ProfileMailingAddress,
            Map<String, dynamic>
          >(mailingAddress, (value) => value.toMap()),
      'middleName': ?middleName,
      'mobilePhoneNumber': ?mobilePhoneNumber,
      'partyTypeString': ?partyTypeString,
      'personalEmailAddress': ?personalEmailAddress,
      'phoneNumber': ?phoneNumber,
      'region': ?region,
      'shippingAddress':
          ?pulumi.Input.mapOptionalInputValue<
            ProfileShippingAddress,
            Map<String, dynamic>
          >(shippingAddress, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountNumber: pulumi.decodeOptionalInput(
        map['accountNumber'],
        pulumi.decodeString,
      ),
      additionalInformation: pulumi.decodeOptionalInput(
        map['additionalInformation'],
        pulumi.decodeString,
      ),
      address: pulumi.decodeOptionalObjectInput(
        map['address'],
        ProfileAddress.fromMap,
      ),
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      billingAddress: pulumi.decodeOptionalObjectInput(
        map['billingAddress'],
        ProfileBillingAddress.fromMap,
      ),
      birthDate: pulumi.decodeOptionalInput(
        map['birthDate'],
        pulumi.decodeString,
      ),
      businessEmailAddress: pulumi.decodeOptionalInput(
        map['businessEmailAddress'],
        pulumi.decodeString,
      ),
      businessName: pulumi.decodeOptionalInput(
        map['businessName'],
        pulumi.decodeString,
      ),
      businessPhoneNumber: pulumi.decodeOptionalInput(
        map['businessPhoneNumber'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      emailAddress: pulumi.decodeOptionalInput(
        map['emailAddress'],
        pulumi.decodeString,
      ),
      firstName: pulumi.decodeOptionalInput(
        map['firstName'],
        pulumi.decodeString,
      ),
      genderString: pulumi.decodeOptionalInput(
        map['genderString'],
        pulumi.decodeString,
      ),
      homePhoneNumber: pulumi.decodeOptionalInput(
        map['homePhoneNumber'],
        pulumi.decodeString,
      ),
      lastName: pulumi.decodeOptionalInput(
        map['lastName'],
        pulumi.decodeString,
      ),
      mailingAddress: pulumi.decodeOptionalObjectInput(
        map['mailingAddress'],
        ProfileMailingAddress.fromMap,
      ),
      middleName: pulumi.decodeOptionalInput(
        map['middleName'],
        pulumi.decodeString,
      ),
      mobilePhoneNumber: pulumi.decodeOptionalInput(
        map['mobilePhoneNumber'],
        pulumi.decodeString,
      ),
      partyTypeString: pulumi.decodeOptionalInput(
        map['partyTypeString'],
        pulumi.decodeString,
      ),
      personalEmailAddress: pulumi.decodeOptionalInput(
        map['personalEmailAddress'],
        pulumi.decodeString,
      ),
      phoneNumber: pulumi.decodeOptionalInput(
        map['phoneNumber'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      shippingAddress: pulumi.decodeOptionalObjectInput(
        map['shippingAddress'],
        ProfileShippingAddress.fromMap,
      ),
    );
  }
}
