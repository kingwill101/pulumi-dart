// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'add_remove_replica_scaling_mechanism_response.dart';
import 'average_load_scaling_trigger_response.dart';

/// Describes the auto scaling policy
class const AutoScalingPolicyResponse({
  /// The mechanism that is used to scale when auto scaling operation is invoked.
  required final pulumi.Input<AddRemoveReplicaScalingMechanismResponse>
  mechanism,

  /// The name of the auto scaling policy.
  required final pulumi.Input<String> name,

  /// Determines when auto scaling operation will be invoked.
  required final pulumi.Input<AverageLoadScalingTriggerResponse> trigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mechanism':
          pulumi.Input.mapInputValue<
            AddRemoveReplicaScalingMechanismResponse,
            Map<String, dynamic>
          >(mechanism, (value) => value.toMap()),
      'name': name,
      'trigger':
          pulumi.Input.mapInputValue<
            AverageLoadScalingTriggerResponse,
            Map<String, dynamic>
          >(trigger, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mechanism: pulumi.decodeObjectInput(
        map['mechanism'],
        AddRemoveReplicaScalingMechanismResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      trigger: pulumi.decodeObjectInput(
        map['trigger'],
        AverageLoadScalingTriggerResponse.fromMap,
      ),
    );
  }
}
