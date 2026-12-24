// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataproc_get_cluster_iam_policy_get_cluster_iam_policy_args_doc}
/// Arguments for getClusterIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_dataproc_get_cluster_iam_policy_get_cluster_iam_policy_args_doc}
class const GetClusterIamPolicyArgs({
  /// The name or relative resource id of the cluster to manage IAM policies for.
  required final pulumi.Input<String> cluster,

  /// The project in which the cluster belongs. If it
  /// is not provided, Terraform will use the provider default.
  final pulumi.Input<String?>? project,

  /// The region in which the cluster belongs. If it
  /// is not provided, Terraform will use the provider default.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cluster': cluster,
      'project': ?project,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cluster: pulumi.decodeInput(map['cluster'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
