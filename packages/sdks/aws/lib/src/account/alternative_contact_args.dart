// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_account_alternative_contact_alternative_contact_args_doc}
/// The set of arguments for AlternativeContact.
/// {@endtemplate}
/// {@macro pulumi_account_alternative_contact_alternative_contact_args_doc}
class const AlternativeContactArgs({
  /// ID of the target account when managing member accounts. Will manage current user's account by default if omitted.
  final pulumi.Input<String?>? accountId,

  /// Type of the alternate contact. Allowed values are: `BILLING`, `OPERATIONS`, `SECURITY`.
  required final pulumi.Input<String> alternateContactType,

  /// An email address for the alternate contact.
  required final pulumi.Input<String> emailAddress,

  /// Name of the alternate contact.
  final pulumi.Input<String?>? name,

  /// Phone number for the alternate contact.
  required final pulumi.Input<String> phoneNumber,

  /// Title for the alternate contact.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'alternateContactType': alternateContactType,
      'emailAddress': emailAddress,
      'name': ?name,
      'phoneNumber': phoneNumber,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      alternateContactType: pulumi.decodeInput(
        map['alternateContactType'],
        pulumi.decodeString,
      ),
      emailAddress: pulumi.decodeInput(
        map['emailAddress'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      phoneNumber: pulumi.decodeInput(map['phoneNumber'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
