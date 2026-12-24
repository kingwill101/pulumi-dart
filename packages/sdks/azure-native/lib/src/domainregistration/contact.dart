// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address.dart';

/// Contact information for domain registration. If 'Domain Privacy' option is not selected then the contact information is made publicly available through the Whois
/// directories as per ICANN requirements.
class const Contact({
  /// Mailing address.
  final pulumi.Input<Address?>? addressMailing,

  /// Email address.
  required final pulumi.Input<String> email,

  /// Fax number.
  final pulumi.Input<String?>? fax,

  /// Job title.
  final pulumi.Input<String?>? jobTitle,

  /// First name.
  required final pulumi.Input<String> nameFirst,

  /// Last name.
  required final pulumi.Input<String> nameLast,

  /// Middle name.
  final pulumi.Input<String?>? nameMiddle,

  /// Organization contact belongs to.
  final pulumi.Input<String?>? organization,

  /// Phone number.
  required final pulumi.Input<String> phone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressMailing':
          ?pulumi.Input.mapOptionalInputValue<Address, Map<String, dynamic>>(
            addressMailing,
            (value) => value.toMap(),
          ),
      'email': email,
      'fax': ?fax,
      'jobTitle': ?jobTitle,
      'nameFirst': nameFirst,
      'nameLast': nameLast,
      'nameMiddle': ?nameMiddle,
      'organization': ?organization,
      'phone': phone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressMailing: pulumi.decodeOptionalObjectInput(
        map['addressMailing'],
        Address.fromMap,
      ),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      fax: pulumi.decodeOptionalInput(map['fax'], pulumi.decodeString),
      jobTitle: pulumi.decodeOptionalInput(
        map['jobTitle'],
        pulumi.decodeString,
      ),
      nameFirst: pulumi.decodeInput(map['nameFirst'], pulumi.decodeString),
      nameLast: pulumi.decodeInput(map['nameLast'], pulumi.decodeString),
      nameMiddle: pulumi.decodeOptionalInput(
        map['nameMiddle'],
        pulumi.decodeString,
      ),
      organization: pulumi.decodeOptionalInput(
        map['organization'],
        pulumi.decodeString,
      ),
      phone: pulumi.decodeInput(map['phone'], pulumi.decodeString),
    );
  }
}
