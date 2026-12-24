// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_observability_fleet_observability_logging_state_response.dart';
import 'fleet_observability_fleet_observability_monitoring_state_response.dart';

/// **FleetObservability**: Hub-wide Feature for FleetObservability feature. state.
class const FleetObservabilityFeatureStateResponse({
  /// The feature state of default logging.
  required final pulumi.Input<
    FleetObservabilityFleetObservabilityLoggingStateResponse
  >
  logging,

  /// The feature state of fleet monitoring.
  required final pulumi.Input<
    FleetObservabilityFleetObservabilityMonitoringStateResponse
  >
  monitoring,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logging':
          pulumi.Input.mapInputValue<
            FleetObservabilityFleetObservabilityLoggingStateResponse,
            Map<String, dynamic>
          >(logging, (value) => value.toMap()),
      'monitoring':
          pulumi.Input.mapInputValue<
            FleetObservabilityFleetObservabilityMonitoringStateResponse,
            Map<String, dynamic>
          >(monitoring, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logging: pulumi.decodeObjectInput(
        map['logging'],
        FleetObservabilityFleetObservabilityLoggingStateResponse.fromMap,
      ),
      monitoring: pulumi.decodeObjectInput(
        map['monitoring'],
        FleetObservabilityFleetObservabilityMonitoringStateResponse.fromMap,
      ),
    );
  }
}
