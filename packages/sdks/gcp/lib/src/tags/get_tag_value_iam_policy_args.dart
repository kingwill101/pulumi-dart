// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_tags_get_tag_value_iam_policy_get_tag_value_iam_policy_args_doc}
/// Arguments for getTagValueIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_tags_get_tag_value_iam_policy_get_tag_value_iam_policy_args_doc}
class const GetTagValueIamPolicyArgs({
  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> tagValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tagValue': tagValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tagValue: pulumi.decodeInput(map['tagValue'], pulumi.decodeString),
    );
  }
}
