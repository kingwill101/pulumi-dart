// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_folder_i_ampolicy_iampolicy_args_doc}
/// The set of arguments for IAMPolicy.
/// {@endtemplate}
/// {@macro pulumi_folder_i_ampolicy_iampolicy_args_doc}
class const IAMPolicyArgs({
  /// The resource name of the folder the policy is attached to. Its format is folders/{folder_id}.
  required final pulumi.Input<String> folder,

  /// The `gcp.organizations.getIAMPolicy` data source that represents
  /// the IAM policy that will be applied to the folder. The policy will be
  /// merged with any existing policy applied to the folder.
  ///
  /// Changing this updates the policy.
  ///
  /// Deleting this removes all policies from the folder, locking out users without
  /// folder-level access.
  required final pulumi.Input<String> policyData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'folder': folder, 'policyData': policyData};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      folder: pulumi.decodeInput(map['folder'], pulumi.decodeString),
      policyData: pulumi.decodeInput(map['policyData'], pulumi.decodeString),
    );
  }
}
