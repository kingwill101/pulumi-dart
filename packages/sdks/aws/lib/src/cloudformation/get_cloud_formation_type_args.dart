// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudformation_get_cloud_formation_type_get_cloud_formation_type_args_doc}
/// Arguments for getCloudFormationType.
/// {@endtemplate}
/// {@macro pulumi_cloudformation_get_cloud_formation_type_get_cloud_formation_type_args_doc}
class const GetCloudFormationTypeArgs({
  /// ARN of the CloudFormation Type. For example, `arn:aws:cloudformation:us-west-2::type/resource/AWS-EC2-VPC`.
  final pulumi.Input<String?>? arn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// CloudFormation Registry Type. For example, `RESOURCE`.
  final pulumi.Input<String?>? type,

  /// CloudFormation Type name. For example, `AWS::EC2::VPC`.
  final pulumi.Input<String?>? typeName,

  /// Identifier of the CloudFormation Type version.
  final pulumi.Input<String?>? versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'region': ?region,
      'type': ?type,
      'typeName': ?typeName,
      'versionId': ?versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      typeName: pulumi.decodeOptionalInput(
        map['typeName'],
        pulumi.decodeString,
      ),
      versionId: pulumi.decodeOptionalInput(
        map['versionId'],
        pulumi.decodeString,
      ),
    );
  }
}
