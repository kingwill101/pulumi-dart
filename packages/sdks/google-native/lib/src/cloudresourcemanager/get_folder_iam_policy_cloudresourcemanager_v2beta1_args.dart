// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudresourcemanager_v2beta1_get_folder_iam_policy_cloudresourcemanager_v2beta1_args_doc}
/// Arguments for getFolderIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_cloudresourcemanager_v2beta1_get_folder_iam_policy_cloudresourcemanager_v2beta1_args_doc}
class const GetFolderIamPolicyCloudresourcemanagerV2beta1Args({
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
