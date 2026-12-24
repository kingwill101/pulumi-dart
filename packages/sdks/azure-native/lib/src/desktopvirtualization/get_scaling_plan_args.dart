// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_desktopvirtualization_get_scaling_plan_args_doc}
/// Arguments for getScalingPlan.
/// {@endtemplate}
/// {@macro pulumi_desktopvirtualization_get_scaling_plan_args_doc}
class const GetScalingPlanArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the scaling plan.
  required final pulumi.Input<String> scalingPlanName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'scalingPlanName': scalingPlanName,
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
    );
  }
}
