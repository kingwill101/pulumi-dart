// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_rds_role_association_role_association_args_doc}
/// The set of arguments for RoleAssociation.
/// {@endtemplate}
/// {@macro pulumi_rds_role_association_role_association_args_doc}
class const RoleAssociationArgs({
  /// DB Instance Identifier to associate with the IAM Role.
  required final pulumi.Input<String> dbInstanceIdentifier,

  /// Name of the feature for association. This can be found in the AWS documentation relevant to the integration or a full list is available in the `SupportedFeatureNames` list returned by [AWS CLI `rds describe-db-engine-versions`](https://docs.aws.amazon.com/cli/latest/reference/rds/describe-db-engine-versions.html).
  required final pulumi.Input<String> featureName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM Role to associate with the DB Instance.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbInstanceIdentifier': dbInstanceIdentifier,
      'featureName': featureName,
      'region': ?region,
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbInstanceIdentifier: pulumi.decodeInput(
        map['dbInstanceIdentifier'],
        pulumi.decodeString,
      ),
      featureName: pulumi.decodeInput(map['featureName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
