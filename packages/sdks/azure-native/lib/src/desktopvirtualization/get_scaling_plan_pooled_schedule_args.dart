// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_desktopvirtualization_get_scaling_plan_pooled_schedule_args_doc}
/// Arguments for getScalingPlanPooledSchedule.
/// {@endtemplate}
/// {@macro pulumi_desktopvirtualization_get_scaling_plan_pooled_schedule_args_doc}
class const GetScalingPlanPooledScheduleArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the scaling plan.
  required final pulumi.Input<String> scalingPlanName,

  /// The name of the ScalingPlanSchedule
  required final pulumi.Input<String> scalingPlanScheduleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'scalingPlanName': scalingPlanName,
      'scalingPlanScheduleName': scalingPlanScheduleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scalingPlanName: pulumi.decodeInput(
        map['scalingPlanName'],
        pulumi.decodeString,
      ),
      scalingPlanScheduleName: pulumi.decodeInput(
        map['scalingPlanScheduleName'],
        pulumi.decodeString,
      ),
    );
  }
}
