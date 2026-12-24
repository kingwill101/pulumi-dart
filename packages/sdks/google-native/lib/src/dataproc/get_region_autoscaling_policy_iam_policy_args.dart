// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataproc_v1_get_region_autoscaling_policy_iam_policy_args_doc}
/// Arguments for getRegionAutoscalingPolicyIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_dataproc_v1_get_region_autoscaling_policy_iam_policy_args_doc}
class const GetRegionAutoscalingPolicyIamPolicyArgs({
  required final pulumi.Input<String> autoscalingPolicyId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> regionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingPolicyId': autoscalingPolicyId,
      'project': ?project,
      'regionId': regionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingPolicyId: pulumi.decodeInput(
        map['autoscalingPolicyId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      regionId: pulumi.decodeInput(map['regionId'], pulumi.decodeString),
    );
  }
}
