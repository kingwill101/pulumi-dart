// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudresourcemanager_v2_get_folder_iam_policy_args_doc}
/// Arguments for getFolderIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_cloudresourcemanager_v2_get_folder_iam_policy_args_doc}
class const GetFolderIamPolicyArgs({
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
