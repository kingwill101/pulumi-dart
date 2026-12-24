// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'add_remove_replica_scaling_mechanism.dart';
import 'average_load_scaling_trigger.dart';

/// Describes the auto scaling policy
class const AutoScalingPolicy({
  /// The mechanism that is used to scale when auto scaling operation is invoked.
  required final pulumi.Input<AddRemoveReplicaScalingMechanism> mechanism,

  /// The name of the auto scaling policy.
  required final pulumi.Input<String> name,

  /// Determines when auto scaling operation will be invoked.
  required final pulumi.Input<AverageLoadScalingTrigger> trigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mechanism':
          pulumi.Input.mapInputValue<
            AddRemoveReplicaScalingMechanism,
            Map<String, dynamic>
          >(mechanism, (value) => value.toMap()),
      'name': name,
      'trigger':
          pulumi.Input.mapInputValue<
            AverageLoadScalingTrigger,
            Map<String, dynamic>
          >(trigger, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mechanism: pulumi.decodeObjectInput(
        map['mechanism'],
        AddRemoveReplicaScalingMechanism.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      trigger: pulumi.decodeObjectInput(
        map['trigger'],
        AverageLoadScalingTrigger.fromMap,
      ),
    );
  }
}
