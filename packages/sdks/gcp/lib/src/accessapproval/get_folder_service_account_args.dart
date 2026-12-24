// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_accessapproval_get_folder_service_account_get_folder_service_account_args_doc}
/// Arguments for getFolderServiceAccount.
/// {@endtemplate}
/// {@macro pulumi_accessapproval_get_folder_service_account_get_folder_service_account_args_doc}
class const GetFolderServiceAccountArgs({
  /// The folder ID the service account was created for.
  required final pulumi.Input<String> folderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'folderId': folderId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      folderId: pulumi.decodeInput(map['folderId'], pulumi.decodeString),
    );
  }
}
