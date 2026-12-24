// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registration_contact_settings_admin_contact.dart';
import 'registration_contact_settings_registrant_contact.dart';
import 'registration_contact_settings_technical_contact.dart';

class const RegistrationContactSettings({
  /// Caution: Anyone with access to this email address, phone number, and/or postal address can take control of the domain.
  /// Warning: For new Registrations, the registrant receives an email confirmation that they must complete within 15 days to
  /// avoid domain suspension.
  /// Structure is documented below.
  required final pulumi.Input<RegistrationContactSettingsAdminContact>
  adminContact,

  /// Required. Privacy setting for the contacts associated with the Registration.
  /// Values are PUBLIC_CONTACT_DATA, PRIVATE_CONTACT_DATA, and REDACTED_CONTACT_DATA
  required final pulumi.Input<String> privacy,

  /// Caution: Anyone with access to this email address, phone number, and/or postal address can take control of the domain.
  /// Warning: For new Registrations, the registrant receives an email confirmation that they must complete within 15 days to
  /// avoid domain suspension.
  /// Structure is documented below.
  required final pulumi.Input<RegistrationContactSettingsRegistrantContact>
  registrantContact,

  /// Caution: Anyone with access to this email address, phone number, and/or postal address can take control of the domain.
  /// Warning: For new Registrations, the registrant receives an email confirmation that they must complete within 15 days to
  /// avoid domain suspension.
  /// Structure is documented below.
  required final pulumi.Input<RegistrationContactSettingsTechnicalContact>
  technicalContact,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminContact':
          pulumi.Input.mapInputValue<
            RegistrationContactSettingsAdminContact,
            Map<String, dynamic>
          >(adminContact, (value) => value.toMap()),
      'privacy': privacy,
      'registrantContact':
          pulumi.Input.mapInputValue<
            RegistrationContactSettingsRegistrantContact,
            Map<String, dynamic>
          >(registrantContact, (value) => value.toMap()),
      'technicalContact':
          pulumi.Input.mapInputValue<
            RegistrationContactSettingsTechnicalContact,
            Map<String, dynamic>
          >(technicalContact, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminContact: pulumi.decodeObjectInput(
        map['adminContact'],
        RegistrationContactSettingsAdminContact.fromMap,
      ),
      privacy: pulumi.decodeInput(map['privacy'], pulumi.decodeString),
      registrantContact: pulumi.decodeObjectInput(
        map['registrantContact'],
        RegistrationContactSettingsRegistrantContact.fromMap,
      ),
      technicalContact: pulumi.decodeObjectInput(
        map['technicalContact'],
        RegistrationContactSettingsTechnicalContact.fromMap,
      ),
    );
  }
}
