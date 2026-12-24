// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_observability_fleet_observability_base_feature_state_response.dart';

/// Feature state for monitoring feature.
class const FleetObservabilityFleetObservabilityMonitoringStateResponse({
  /// The base feature state of fleet monitoring feature.
  required final pulumi.Input<
    FleetObservabilityFleetObservabilityBaseFeatureStateResponse
  >
  state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'state':
          pulumi.Input.mapInputValue<
            FleetObservabilityFleetObservabilityBaseFeatureStateResponse,
            Map<String, dynamic>
          >(state, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      state: pulumi.decodeObjectInput(
        map['state'],
        FleetObservabilityFleetObservabilityBaseFeatureStateResponse.fromMap,
      ),
    );
  }
}
