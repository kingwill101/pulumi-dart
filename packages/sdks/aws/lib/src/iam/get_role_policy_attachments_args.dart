// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_get_role_policy_attachments_get_role_policy_attachments_args_doc}
/// Arguments for getRolePolicyAttachments.
/// {@endtemplate}
/// {@macro pulumi_iam_get_role_policy_attachments_get_role_policy_attachments_args_doc}
class const GetRolePolicyAttachmentsArgs({
  /// Path prefix for filtering the results.
  final pulumi.Input<String?>? pathPrefix,

  /// Name of the IAM role.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> roleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pathPrefix': ?pathPrefix, 'roleName': roleName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pathPrefix: pulumi.decodeOptionalInput(
        map['pathPrefix'],
        pulumi.decodeString,
      ),
      roleName: pulumi.decodeInput(map['roleName'], pulumi.decodeString),
    );
  }
}
