// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_managed_folder_iam_policy_get_managed_folder_iam_policy_args_doc}
/// Arguments for getManagedFolderIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_storage_get_managed_folder_iam_policy_get_managed_folder_iam_policy_args_doc}
class const GetManagedFolderIamPolicyArgs({
  required final pulumi.Input<String> bucket,
  required final pulumi.Input<String> managedFolder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucket': bucket, 'managedFolder': managedFolder};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      managedFolder: pulumi.decodeInput(
        map['managedFolder'],
        pulumi.decodeString,
      ),
    );
  }
}
