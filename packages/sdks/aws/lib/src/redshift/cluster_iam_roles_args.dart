// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redshift_cluster_iam_roles_cluster_iam_roles_args_doc}
/// The set of arguments for ClusterIamRoles.
/// {@endtemplate}
/// {@macro pulumi_redshift_cluster_iam_roles_cluster_iam_roles_args_doc}
class const ClusterIamRolesArgs({
  /// The name of the Redshift Cluster IAM Roles.
  required final pulumi.Input<String> clusterIdentifier,

  /// ARN for the IAM role that was set as default for the cluster when the cluster was created.
  final pulumi.Input<String?>? defaultIamRoleArn,

  /// A list of IAM Role ARNs to associate with the cluster. A maximum of 50 (or 10 in ISO regions) can be associated with the cluster at any time.
  final pulumi.Input<List<String>?>? iamRoleArns,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterIdentifier': clusterIdentifier,
      'defaultIamRoleArn': ?defaultIamRoleArn,
      'iamRoleArns': ?iamRoleArns,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterIdentifier: pulumi.decodeInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      defaultIamRoleArn: pulumi.decodeOptionalInput(
        map['defaultIamRoleArn'],
        pulumi.decodeString,
      ),
      iamRoleArns: pulumi.decodeOptionalInput(
        map['iamRoleArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
