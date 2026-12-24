// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_odb_get_iam_role_association_get_iam_role_association_args_doc}
/// Arguments for getIamRoleAssociation.
/// {@endtemplate}
/// {@macro pulumi_odb_get_iam_role_association_get_iam_role_association_args_doc}
class const GetIamRoleAssociationArgs({
  /// IAM role ARN to look up.
  required final pulumi.Input<String> iamRoleArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Oracle Database@AWS resource ARN associated with the IAM role.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> resourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iamRoleArn': iamRoleArn,
      'region': ?region,
      'resourceArn': resourceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iamRoleArn: pulumi.decodeInput(map['iamRoleArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
    );
  }
}
