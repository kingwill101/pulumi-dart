// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_observability_fleet_observability_logging_state_response_gkehub_v1beta.dart';
import 'fleet_observability_fleet_observability_monitoring_state_response_gkehub_v1beta.dart';

/// **FleetObservability**: Hub-wide Feature for FleetObservability feature. state.
class const FleetObservabilityFeatureStateResponseGkehubV1beta({
  /// The feature state of default logging.
  required final pulumi.Input<
    FleetObservabilityFleetObservabilityLoggingStateResponseGkehubV1beta
  >
  logging,

  /// The feature state of fleet monitoring.
  required final pulumi.Input<
    FleetObservabilityFleetObservabilityMonitoringStateResponseGkehubV1beta
  >
  monitoring,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logging':
          pulumi.Input.mapInputValue<
            FleetObservabilityFleetObservabilityLoggingStateResponseGkehubV1beta,
            Map<String, dynamic>
          >(logging, (value) => value.toMap()),
      'monitoring':
          pulumi.Input.mapInputValue<
            FleetObservabilityFleetObservabilityMonitoringStateResponseGkehubV1beta,
            Map<String, dynamic>
          >(monitoring, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logging: pulumi.decodeObjectInput(
        map['logging'],
        FleetObservabilityFleetObservabilityLoggingStateResponseGkehubV1beta
            .fromMap,
      ),
      monitoring: pulumi.decodeObjectInput(
        map['monitoring'],
        FleetObservabilityFleetObservabilityMonitoringStateResponseGkehubV1beta
            .fromMap,
      ),
    );
  }
}
