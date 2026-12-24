// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_listener_outlier_detection_base_ejection_duration.dart';
import 'get_virtual_node_spec_listener_outlier_detection_interval.dart';

class const GetVirtualNodeSpecListenerOutlierDetection({
  /// Base amount of time for which a host is ejected. See `spec.listener.outlier_detection.base_ejection_duration` Block for details.
  required final pulumi.Input<
    List<GetVirtualNodeSpecListenerOutlierDetectionBaseEjectionDuration>
  >
  baseEjectionDurations,

  /// Time interval between ejection sweep analysis. See `spec.listener.outlier_detection.interval` Block for details.
  required final pulumi.Input<
    List<GetVirtualNodeSpecListenerOutlierDetectionInterval>
  >
  intervals,

  /// Maximum percentage of hosts in load balancing pool for upstream service that can be ejected.
  required final pulumi.Input<int> maxEjectionPercent,

  /// Number of consecutive `5xx` errors required for ejection.
  required final pulumi.Input<int> maxServerErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseEjectionDurations':
          pulumi.Input.mapInputValue<
            List<
              GetVirtualNodeSpecListenerOutlierDetectionBaseEjectionDuration
            >,
            List<Map<String, dynamic>>
          >(
            baseEjectionDurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerOutlierDetectionBaseEjectionDuration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'intervals':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListenerOutlierDetectionInterval>,
            List<Map<String, dynamic>>
          >(
            intervals,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListenerOutlierDetectionInterval,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxEjectionPercent': maxEjectionPercent,
      'maxServerErrors': maxServerErrors,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseEjectionDurations: pulumi.decodeInput(
        map['baseEjectionDurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecListenerOutlierDetectionBaseEjectionDuration
              .fromMap,
        ),
      ),
      intervals: pulumi.decodeInput(
        map['intervals'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecListenerOutlierDetectionInterval.fromMap,
        ),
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
