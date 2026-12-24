// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_trim_iam_role_path_trim_iam_role_path_args_doc}
/// Arguments for trimIamRolePath.
/// {@endtemplate}
/// {@macro pulumi_index_trim_iam_role_path_trim_iam_role_path_args_doc}
class const TrimIamRolePathArgs({
  /// IAM role Amazon Resource Name (ARN)
  required final pulumi.Input<String> arn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arn': arn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(arn: pulumi.decodeInput(map['arn'], pulumi.decodeString));
  }
}
