// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_essentialcontacts_v1_get_folder_contact_args_doc}
/// Arguments for getFolderContact.
/// {@endtemplate}
/// {@macro pulumi_essentialcontacts_v1_get_folder_contact_args_doc}
class const GetFolderContactArgs({
  required final pulumi.Input<String> contactId,
  required final pulumi.Input<String> folderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'contactId': contactId, 'folderId': folderId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactId: pulumi.decodeInput(map['contactId'], pulumi.decodeString),
      folderId: pulumi.decodeInput(map['folderId'], pulumi.decodeString),
    );
  }
}
