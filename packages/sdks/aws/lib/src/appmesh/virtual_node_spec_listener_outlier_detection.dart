// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_listener_outlier_detection_base_ejection_duration.dart';
import 'virtual_node_spec_listener_outlier_detection_interval.dart';

class const VirtualNodeSpecListenerOutlierDetection({
  /// Base amount of time for which a host is ejected. See `spec.listener.outlier_detection.base_ejection_duration` Block for details.
  required final pulumi.Input<
    VirtualNodeSpecListenerOutlierDetectionBaseEjectionDuration
  >
  baseEjectionDuration,

  /// Time interval between ejection sweep analysis. See `spec.listener.outlier_detection.interval` Block for details.
  required final pulumi.Input<VirtualNodeSpecListenerOutlierDetectionInterval>
  interval,

  /// Maximum percentage of hosts in load balancing pool for upstream service that can be ejected. Will eject at least one host regardless of the value. Minimum value of `0`. Maximum value of `100`.
  required final pulumi.Input<int> maxEjectionPercent,

  /// Number of consecutive `5xx` errors required for ejection. Minimum value of `1`.
  required final pulumi.Input<int> maxServerErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseEjectionDuration':
          pulumi.Input.mapInputValue<
            VirtualNodeSpecListenerOutlierDetectionBaseEjectionDuration,
            Map<String, dynamic>
          >(baseEjectionDuration, (value) => value.toMap()),
      'interval':
          pulumi.Input.mapInputValue<
            VirtualNodeSpecListenerOutlierDetectionInterval,
            Map<String, dynamic>
          >(interval, (value) => value.toMap()),
      'maxEjectionPercent': maxEjectionPercent,
      'maxServerErrors': maxServerErrors,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseEjectionDuration: pulumi.decodeObjectInput(
        map['baseEjectionDuration'],
        VirtualNodeSpecListenerOutlierDetectionBaseEjectionDuration.fromMap,
      ),
      interval: pulumi.decodeObjectInput(
        map['interval'],
        VirtualNodeSpecListenerOutlierDetectionInterval.fromMap,
      ),
      maxEjectionPercent: pulumi.decodeInput(
        map['maxEjectionPercent'],
        pulumi.decodeInt,
      ),
      maxServerErrors: pulumi.decodeInput(
        map['maxServerErrors'],
        pulumi.decodeInt,
      ),
    );
  }
}
