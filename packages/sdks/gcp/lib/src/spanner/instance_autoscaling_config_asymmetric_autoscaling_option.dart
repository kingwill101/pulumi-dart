// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_autoscaling_config_asymmetric_autoscaling_option_overrides.dart';
import 'instance_autoscaling_config_asymmetric_autoscaling_option_replica_selection.dart';

class const InstanceAutoscalingConfigAsymmetricAutoscalingOption({
  /// A nested object resource.
  /// Structure is documented below.
  required final pulumi.Input<
    InstanceAutoscalingConfigAsymmetricAutoscalingOptionOverrides
  >
  overrides,

  /// A nested object resource.
  /// Structure is documented below.
  required final pulumi.Input<
    InstanceAutoscalingConfigAsymmetricAutoscalingOptionReplicaSelection
  >
  replicaSelection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'overrides':
          pulumi.Input.mapInputValue<
            InstanceAutoscalingConfigAsymmetricAutoscalingOptionOverrides,
            Map<String, dynamic>
          >(overrides, (value) => value.toMap()),
      'replicaSelection':
          pulumi.Input.mapInputValue<
            InstanceAutoscalingConfigAsymmetricAutoscalingOptionReplicaSelection,
            Map<String, dynamic>
          >(replicaSelection, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      overrides: pulumi.decodeObjectInput(
        map['overrides'],
        InstanceAutoscalingConfigAsymmetricAutoscalingOptionOverrides.fromMap,
      ),
      replicaSelection: pulumi.decodeObjectInput(
        map['replicaSelection'],
        InstanceAutoscalingConfigAsymmetricAutoscalingOptionReplicaSelection
            .fromMap,
      ),
    );
  }
}
