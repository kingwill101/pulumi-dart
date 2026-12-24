// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudcontrol_get_resource_get_resource_args_doc}
/// Arguments for getResource.
/// {@endtemplate}
/// {@macro pulumi_cloudcontrol_get_resource_get_resource_args_doc}
class const GetResourceArgs({
  /// Identifier of the CloudFormation resource type. For example, `vpc-12345678`.
  required final pulumi.Input<String> identifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM Role to assume for operations.
  final pulumi.Input<String?>? roleArn,

  /// CloudFormation resource type name. For example, `AWS::EC2::VPC`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> typeName,

  /// Identifier of the CloudFormation resource type version.
  final pulumi.Input<String?>? typeVersionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identifier': identifier,
      'region': ?region,
      'roleArn': ?roleArn,
      'typeName': typeName,
      'typeVersionId': ?typeVersionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identifier: pulumi.decodeInput(map['identifier'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      typeName: pulumi.decodeInput(map['typeName'], pulumi.decodeString),
      typeVersionId: pulumi.decodeOptionalInput(
        map['typeVersionId'],
        pulumi.decodeString,
      ),
    );
  }
}
