// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_inspector_assessment_target_assessment_target_args_doc}
/// The set of arguments for AssessmentTarget.
/// {@endtemplate}
/// {@macro pulumi_inspector_assessment_target_assessment_target_args_doc}
class const AssessmentTargetArgs({
  /// The name of the assessment target.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Inspector Resource Group ARN stating tags for instance matching. If not specified, all EC2 instances in the current AWS account and region are included in the assessment target.
  final pulumi.Input<String?>? resourceGroupArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'region': ?region,
      'resourceGroupArn': ?resourceGroupArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceGroupArn: pulumi.decodeOptionalInput(
        map['resourceGroupArn'],
        pulumi.decodeString,
      ),
    );
  }
}
