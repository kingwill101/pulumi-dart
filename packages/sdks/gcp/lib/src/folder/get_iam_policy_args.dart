// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_folder_get_iam_policy_get_iam_policy_args_doc}
/// Arguments for getIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_folder_get_iam_policy_get_iam_policy_args_doc}
class const GetIamPolicyArgs({
  /// The resource name of the folder the policy is attached to. Its format is folders/{folder_id}.
  required final pulumi.Input<String> folder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'folder': folder};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(folder: pulumi.decodeInput(map['folder'], pulumi.decodeString));
  }
}
