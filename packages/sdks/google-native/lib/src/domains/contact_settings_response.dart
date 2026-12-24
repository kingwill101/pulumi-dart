// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_response.dart';

/// Defines the contact information associated with a `Registration`. [ICANN](https://icann.org/) requires all domain names to have associated contact information. The `registrant_contact` is considered the domain's legal owner, and often the other contacts are identical.
class const ContactSettingsResponse({
  /// The administrative contact for the `Registration`.
  required final pulumi.Input<ContactResponse> adminContact,

  /// Privacy setting for the contacts associated with the `Registration`.
  required final pulumi.Input<String> privacy,

  /// The registrant contact for the `Registration`. *Caution: Anyone with access to this email address, phone number, and/or postal address can take control of the domain.* *Warning: For new `Registration`s, the registrant receives an email confirmation that they must complete within 15 days to avoid domain suspension.*
  required final pulumi.Input<ContactResponse> registrantContact,

  /// The technical contact for the `Registration`.
  required final pulumi.Input<ContactResponse> technicalContact,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminContact':
          pulumi.Input.mapInputValue<ContactResponse, Map<String, dynamic>>(
            adminContact,
            (value) => value.toMap(),
          ),
      'privacy': privacy,
      'registrantContact':
          pulumi.Input.mapInputValue<ContactResponse, Map<String, dynamic>>(
            registrantContact,
            (value) => value.toMap(),
          ),
      'technicalContact':
          pulumi.Input.mapInputValue<ContactResponse, Map<String, dynamic>>(
            technicalContact,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminContact: pulumi.decodeObjectInput(
        map['adminContact'],
        ContactResponse.fromMap,
      ),
      privacy: pulumi.decodeInput(map['privacy'], pulumi.decodeString),
      registrantContact: pulumi.decodeObjectInput(
        map['registrantContact'],
        ContactResponse.fromMap,
      ),
      technicalContact: pulumi.decodeObjectInput(
        map['technicalContact'],
        ContactResponse.fromMap,
      ),
    );
  }
}
