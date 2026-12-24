// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_health_condition.dart';

/// PodVolumeHealth contains health information for a volume used by a pod, reported by the CSI node plugin via the kubelet.
class const PodVolumeHealth({
  /// conditions is the set of adverse conditions reported by the CSI node plugin for this volume on this node. At most 16 conditions may be reported.
  final pulumi.Input<List<VolumeHealthCondition>?>? healthConditions,

  /// lastTransitionTime is when the current set of conditions first appeared.
  final pulumi.Input<String?>? lastTransitionTime,

  /// name matches an entry in pod.spec.volumes.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeHealthCondition>,
            List<Map<String, dynamic>>
          >(
            healthConditions,
            (value) =>
                pulumi.Input.encodeList<
                  VolumeHealthCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastTransitionTime': ?lastTransitionTime,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthConditions: pulumi.decodeOptionalInput(
        map['healthConditions'],
        (value) =>
            pulumi.decodeObjectList(value, VolumeHealthCondition.fromMap),
      ),
      lastTransitionTime: pulumi.decodeOptionalInput(
        map['lastTransitionTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
