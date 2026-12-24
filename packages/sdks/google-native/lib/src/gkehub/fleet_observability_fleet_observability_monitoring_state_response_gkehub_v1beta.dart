// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_observability_fleet_observability_base_feature_state_response_gkehub_v1beta.dart';

/// Feature state for monitoring feature.
class const FleetObservabilityFleetObservabilityMonitoringStateResponseGkehubV1beta({
  /// The base feature state of fleet monitoring feature.
  required final pulumi.Input<
    FleetObservabilityFleetObservabilityBaseFeatureStateResponseGkehubV1beta
  >
  state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'state':
          pulumi.Input.mapInputValue<
            FleetObservabilityFleetObservabilityBaseFeatureStateResponseGkehubV1beta,
            Map<String, dynamic>
          >(state, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      state: pulumi.decodeObjectInput(
        map['state'],
        FleetObservabilityFleetObservabilityBaseFeatureStateResponseGkehubV1beta
            .fromMap,
      ),
    );
  }
}
