// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capacity_provider_auto_scaling_group_provider_managed_scaling.dart';

class const CapacityProviderAutoScalingGroupProvider({
  /// ARN of the associated Auto Scaling group.
  required final pulumi.Input<String> autoScalingGroupArn,

  /// Enables or disables a graceful shutdown of instances without disturbing workloads. Valid values are `ENABLED` and `DISABLED`. The default value is `ENABLED` when a capacity provider is created.
  final pulumi.Input<String?>? managedDraining,

  /// Configuration block defining the parameters of the auto scaling. Detailed below.
  final pulumi.Input<CapacityProviderAutoScalingGroupProviderManagedScaling?>?
  managedScaling,

  /// Enables or disables container-aware termination of instances in the Auto Scaling group when scale-in happens. Valid values are `ENABLED` and `DISABLED`.
  final pulumi.Input<String?>? managedTerminationProtection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoScalingGroupArn': autoScalingGroupArn,
      'managedDraining': ?managedDraining,
      'managedScaling':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityProviderAutoScalingGroupProviderManagedScaling,
            Map<String, dynamic>
          >(managedScaling, (value) => value.toMap()),
      'managedTerminationProtection': ?managedTerminationProtection,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoScalingGroupArn: pulumi.decodeInput(
        map['autoScalingGroupArn'],
        pulumi.decodeString,
      ),
      managedDraining: pulumi.decodeOptionalInput(
        map['managedDraining'],
        pulumi.decodeString,
      ),
      managedScaling: pulumi.decodeOptionalObjectInput(
        map['managedScaling'],
        CapacityProviderAutoScalingGroupProviderManagedScaling.fromMap,
      ),
      managedTerminationProtection: pulumi.decodeOptionalInput(
        map['managedTerminationProtection'],
        pulumi.decodeString,
      ),
    );
  }
}
