// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudcontrol_resource_resource_args_doc}
/// The set of arguments for Resource.
/// {@endtemplate}
/// {@macro pulumi_cloudcontrol_resource_resource_args_doc}
class const ResourceArgs({
  /// JSON string matching the CloudFormation resource type schema with desired configuration.
  required final pulumi.Input<String> desiredState,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM Role to assume for operations.
  final pulumi.Input<String?>? roleArn,

  /// JSON string of the CloudFormation resource type schema which is used for plan time validation where possible. Automatically fetched if not provided. In large scale environments with multiple resources using the same `typeName`, it is recommended to fetch the schema once via the `aws.cloudformation.CloudFormationType` data source and use this argument to reduce `DescribeType` API operation throttling. This value is marked sensitive only to prevent large plan differences from showing.
  final pulumi.Input<String?>? schema,

  /// CloudFormation resource type name. For example, `AWS::EC2::VPC`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> typeName,

  /// Identifier of the CloudFormation resource type version.
  final pulumi.Input<String?>? typeVersionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'desiredState': desiredState,
      'region': ?region,
      'roleArn': ?roleArn,
      'schema': ?schema,
      'typeName': typeName,
      'typeVersionId': ?typeVersionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      desiredState: pulumi.decodeInput(
        map['desiredState'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      schema: pulumi.decodeOptionalInput(map['schema'], pulumi.decodeString),
      typeName: pulumi.decodeInput(map['typeName'], pulumi.decodeString),
      typeVersionId: pulumi.decodeOptionalInput(
        map['typeVersionId'],
        pulumi.decodeString,
      ),
    );
  }
}
