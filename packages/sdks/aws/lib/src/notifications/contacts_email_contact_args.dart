// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_notifications_contacts_email_contact_contacts_email_contact_args_doc}
/// The set of arguments for ContactsEmailContact.
/// {@endtemplate}
/// {@macro pulumi_notifications_contacts_email_contact_contacts_email_contact_args_doc}
class const ContactsEmailContactArgs({
  /// Email address for the contact. Must be between 6 and 254 characters and match an email pattern.
  required final pulumi.Input<String> emailAddress,

  /// Name of the email contact. Must be between 1 and 64 characters and can contain alphanumeric characters, underscores, tildes, periods, and hyphens.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emailAddress': emailAddress,
      'name': ?name,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailAddress: pulumi.decodeInput(
        map['emailAddress'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
