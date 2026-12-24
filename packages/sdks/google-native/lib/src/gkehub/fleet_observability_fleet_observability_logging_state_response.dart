// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_observability_fleet_observability_base_feature_state_response.dart';

/// Feature state for logging feature.
class const FleetObservabilityFleetObservabilityLoggingStateResponse({
  /// The base feature state of fleet default log.
  required final pulumi.Input<
    FleetObservabilityFleetObservabilityBaseFeatureStateResponse
  >
  defaultLog,

  /// The base feature state of fleet scope log.
  required final pulumi.Input<
    FleetObservabilityFleetObservabilityBaseFeatureStateResponse
  >
  scopeLog,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultLog':
          pulumi.Input.mapInputValue<
            FleetObservabilityFleetObservabilityBaseFeatureStateResponse,
            Map<String, dynamic>
          >(defaultLog, (value) => value.toMap()),
      'scopeLog':
          pulumi.Input.mapInputValue<
            FleetObservabilityFleetObservabilityBaseFeatureStateResponse,
            Map<String, dynamic>
          >(scopeLog, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultLog: pulumi.decodeObjectInput(
        map['defaultLog'],
        FleetObservabilityFleetObservabilityBaseFeatureStateResponse.fromMap,
      ),
      scopeLog: pulumi.decodeObjectInput(
        map['scopeLog'],
        FleetObservabilityFleetObservabilityBaseFeatureStateResponse.fromMap,
      ),
    );
  }
}
