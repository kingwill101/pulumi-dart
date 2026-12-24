// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ScalingPlanHostPoolAssociation resources.
class const ScalingPlanHostPoolAssociationState({
  /// Should the Scaling Plan be enabled on this Host Pool.
  final pulumi.Input<bool?>? enabled,

  /// The resource ID for the Virtual Desktop Host Pool. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? hostPoolId,

  /// The resource ID for the Virtual Desktop Scaling Plan. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? scalingPlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'hostPoolId': ?hostPoolId,
      'scalingPlanId': ?scalingPlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      hostPoolId: pulumi.decodeOptionalInput(
        map['hostPoolId'],
        pulumi.decodeString,
      ),
      scalingPlanId: pulumi.decodeOptionalInput(
        map['scalingPlanId'],
        pulumi.decodeString,
      ),
    );
  }
}
