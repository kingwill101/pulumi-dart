// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact.dart';
import 'contact_settings_privacy.dart';

/// Defines the contact information associated with a `Registration`. [ICANN](https://icann.org/) requires all domain names to have associated contact information. The `registrant_contact` is considered the domain's legal owner, and often the other contacts are identical.
class const ContactSettings({
  /// The administrative contact for the `Registration`.
  required final pulumi.Input<Contact> adminContact,

  /// Privacy setting for the contacts associated with the `Registration`.
  required final pulumi.Input<ContactSettingsPrivacy> privacy,

  /// The registrant contact for the `Registration`. *Caution: Anyone with access to this email address, phone number, and/or postal address can take control of the domain.* *Warning: For new `Registration`s, the registrant receives an email confirmation that they must complete within 15 days to avoid domain suspension.*
  required final pulumi.Input<Contact> registrantContact,

  /// The technical contact for the `Registration`.
  required final pulumi.Input<Contact> technicalContact,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminContact': pulumi.Input.mapInputValue<Contact, Map<String, dynamic>>(
        adminContact,
        (value) => value.toMap(),
      ),
      'privacy': pulumi.Input.mapInputValue<ContactSettingsPrivacy, String>(
        privacy,
        (value) => value.wireValue,
      ),
      'registrantContact':
          pulumi.Input.mapInputValue<Contact, Map<String, dynamic>>(
            registrantContact,
            (value) => value.toMap(),
          ),
      'technicalContact':
          pulumi.Input.mapInputValue<Contact, Map<String, dynamic>>(
            technicalContact,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminContact: pulumi.decodeObjectInput(
        map['adminContact'],
        Contact.fromMap,
      ),
      privacy: pulumi.decodeEnumInput(
        map['privacy'],
        ContactSettingsPrivacy.fromValue,
      ),
      registrantContact: pulumi.decodeObjectInput(
        map['registrantContact'],
        Contact.fromMap,
      ),
      technicalContact: pulumi.decodeObjectInput(
        map['technicalContact'],
        Contact.fromMap,
      ),
    );
  }
}
