// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_essentialcontacts_v1_get_contact_args_doc}
/// Arguments for getContact.
/// {@endtemplate}
/// {@macro pulumi_essentialcontacts_v1_get_contact_args_doc}
class const GetContactArgs({
  required final pulumi.Input<String> contactId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'contactId': contactId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactId: pulumi.decodeInput(map['contactId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
