// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_observability_fleet_observability_base_feature_state_response_gkehub_v1alpha.dart';

/// Feature state for logging feature.
class const FleetObservabilityFleetObservabilityLoggingStateResponseGkehubV1alpha({
  /// The base feature state of fleet default log.
  required final pulumi.Input<
    FleetObservabilityFleetObservabilityBaseFeatureStateResponseGkehubV1alpha
  >
  defaultLog,

  /// The base feature state of fleet scope log.
  required final pulumi.Input<
    FleetObservabilityFleetObservabilityBaseFeatureStateResponseGkehubV1alpha
  >
  scopeLog,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultLog':
          pulumi.Input.mapInputValue<
            FleetObservabilityFleetObservabilityBaseFeatureStateResponseGkehubV1alpha,
            Map<String, dynamic>
          >(defaultLog, (value) => value.toMap()),
      'scopeLog':
          pulumi.Input.mapInputValue<
            FleetObservabilityFleetObservabilityBaseFeatureStateResponseGkehubV1alpha,
            Map<String, dynamic>
          >(scopeLog, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultLog: pulumi.decodeObjectInput(
        map['defaultLog'],
        FleetObservabilityFleetObservabilityBaseFeatureStateResponseGkehubV1alpha
            .fromMap,
      ),
      scopeLog: pulumi.decodeObjectInput(
        map['scopeLog'],
        FleetObservabilityFleetObservabilityBaseFeatureStateResponseGkehubV1alpha
            .fromMap,
      ),
    );
  }
}
