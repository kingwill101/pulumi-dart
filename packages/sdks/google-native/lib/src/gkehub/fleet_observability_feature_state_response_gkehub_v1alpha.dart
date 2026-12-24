// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_observability_fleet_observability_logging_state_response_gkehub_v1alpha.dart';
import 'fleet_observability_fleet_observability_monitoring_state_response_gkehub_v1alpha.dart';

/// **FleetObservability**: Hub-wide Feature for FleetObservability feature. state.
class const FleetObservabilityFeatureStateResponseGkehubV1alpha({
  /// The feature state of default logging.
  required final pulumi.Input<
    FleetObservabilityFleetObservabilityLoggingStateResponseGkehubV1alpha
  >
  logging,

  /// The feature state of fleet monitoring.
  required final pulumi.Input<
    FleetObservabilityFleetObservabilityMonitoringStateResponseGkehubV1alpha
  >
  monitoring,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logging':
          pulumi.Input.mapInputValue<
            FleetObservabilityFleetObservabilityLoggingStateResponseGkehubV1alpha,
            Map<String, dynamic>
          >(logging, (value) => value.toMap()),
      'monitoring':
          pulumi.Input.mapInputValue<
            FleetObservabilityFleetObservabilityMonitoringStateResponseGkehubV1alpha,
            Map<String, dynamic>
          >(monitoring, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logging: pulumi.decodeObjectInput(
        map['logging'],
        FleetObservabilityFleetObservabilityLoggingStateResponseGkehubV1alpha
            .fromMap,
      ),
      monitoring: pulumi.decodeObjectInput(
        map['monitoring'],
        FleetObservabilityFleetObservabilityMonitoringStateResponseGkehubV1alpha
            .fromMap,
      ),
    );
  }
}
