// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_desktopvirtualization_scaling_plan_host_pool_association_scaling_plan_host_pool_association_args_doc}
/// The set of arguments for ScalingPlanHostPoolAssociation.
/// {@endtemplate}
/// {@macro pulumi_desktopvirtualization_scaling_plan_host_pool_association_scaling_plan_host_pool_association_args_doc}
class const ScalingPlanHostPoolAssociationArgs({
  /// Should the Scaling Plan be enabled on this Host Pool.
  required final pulumi.Input<bool> enabled,

  /// The resource ID for the Virtual Desktop Host Pool. Changing this forces a new resource to be created.
  required final pulumi.Input<String> hostPoolId,

  /// The resource ID for the Virtual Desktop Scaling Plan. Changing this forces a new resource to be created.
  required final pulumi.Input<String> scalingPlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'hostPoolId': hostPoolId,
      'scalingPlanId': scalingPlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      hostPoolId: pulumi.decodeInput(map['hostPoolId'], pulumi.decodeString),
      scalingPlanId: pulumi.decodeInput(
        map['scalingPlanId'],
        pulumi.decodeString,
      ),
    );
  }
}
