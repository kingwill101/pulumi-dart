// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bigtable_get_instance_iam_policy_get_instance_iam_policy_args_doc}
/// Arguments for getInstanceIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_bigtable_get_instance_iam_policy_get_instance_iam_policy_args_doc}
class const GetInstanceIamPolicyArgs({
  /// The name or relative resource id of the instance to manage IAM policies for.
  required final pulumi.Input<String> instance,

  /// The project in which the instance belongs. If it
  /// is not provided, Terraform will use the provider default.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'instance': instance, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
