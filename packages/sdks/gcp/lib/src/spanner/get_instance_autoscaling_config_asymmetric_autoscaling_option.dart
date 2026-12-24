// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_autoscaling_config_asymmetric_autoscaling_option_override.dart';
import 'get_instance_autoscaling_config_asymmetric_autoscaling_option_replica_selection.dart';

class const GetInstanceAutoscalingConfigAsymmetricAutoscalingOption({
  /// A nested object resource.
  required final pulumi.Input<
    List<GetInstanceAutoscalingConfigAsymmetricAutoscalingOptionOverride>
  >
  overrides,

  /// A nested object resource.
  required final pulumi.Input<
    List<
      GetInstanceAutoscalingConfigAsymmetricAutoscalingOptionReplicaSelection
    >
  >
  replicaSelections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'overrides':
          pulumi.Input.mapInputValue<
            List<
              GetInstanceAutoscalingConfigAsymmetricAutoscalingOptionOverride
            >,
            List<Map<String, dynamic>>
          >(
            overrides,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceAutoscalingConfigAsymmetricAutoscalingOptionOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'replicaSelections':
          pulumi.Input.mapInputValue<
            List<
              GetInstanceAutoscalingConfigAsymmetricAutoscalingOptionReplicaSelection
            >,
            List<Map<String, dynamic>>
          >(
            replicaSelections,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceAutoscalingConfigAsymmetricAutoscalingOptionReplicaSelection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      overrides: pulumi.decodeInput(
        map['overrides'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceAutoscalingConfigAsymmetricAutoscalingOptionOverride
              .fromMap,
        ),
      ),
      replicaSelections: pulumi.decodeInput(
        map['replicaSelections'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceAutoscalingConfigAsymmetricAutoscalingOptionReplicaSelection
              .fromMap,
        ),
      ),
    );
  }
}
