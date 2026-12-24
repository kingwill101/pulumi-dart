// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_tags_get_tag_key_iam_policy_get_tag_key_iam_policy_args_doc}
/// Arguments for getTagKeyIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_tags_get_tag_key_iam_policy_get_tag_key_iam_policy_args_doc}
class const GetTagKeyIamPolicyArgs({
  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> tagKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tagKey': tagKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(tagKey: pulumi.decodeInput(map['tagKey'], pulumi.decodeString));
  }
}
