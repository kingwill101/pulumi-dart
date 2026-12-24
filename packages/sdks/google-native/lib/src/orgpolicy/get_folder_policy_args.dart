// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_orgpolicy_v2_get_folder_policy_args_doc}
/// Arguments for getFolderPolicy.
/// {@endtemplate}
/// {@macro pulumi_orgpolicy_v2_get_folder_policy_args_doc}
class const GetFolderPolicyArgs({
  required final pulumi.Input<String> folderId,
  required final pulumi.Input<String> policyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'folderId': folderId, 'policyId': policyId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      folderId: pulumi.decodeInput(map['folderId'], pulumi.decodeString),
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
    );
  }
}
