// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_dev_experience_feature_state_response.dart';
import 'cluster_upgrade_fleet_state_response.dart';
import 'feature_state_response.dart';
import 'fleet_observability_feature_state_response.dart';

/// CommonFeatureState contains Hub-wide Feature status information.
class const CommonFeatureStateResponse({
  /// Appdevexperience specific state.
  required final pulumi.Input<AppDevExperienceFeatureStateResponse>
  appdevexperience,

  /// ClusterUpgrade fleet-level state.
  required final pulumi.Input<ClusterUpgradeFleetStateResponse> clusterupgrade,

  /// FleetObservability feature state.
  required final pulumi.Input<FleetObservabilityFeatureStateResponse>
  fleetobservability,

  /// The "running state" of the Feature in this Hub.
  required final pulumi.Input<FeatureStateResponse> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appdevexperience':
          pulumi.Input.mapInputValue<
            AppDevExperienceFeatureStateResponse,
            Map<String, dynamic>
          >(appdevexperience, (value) => value.toMap()),
      'clusterupgrade':
          pulumi.Input.mapInputValue<
            ClusterUpgradeFleetStateResponse,
            Map<String, dynamic>
          >(clusterupgrade, (value) => value.toMap()),
      'fleetobservability':
          pulumi.Input.mapInputValue<
            FleetObservabilityFeatureStateResponse,
            Map<String, dynamic>
          >(fleetobservability, (value) => value.toMap()),
      'state':
          pulumi.Input.mapInputValue<
            FeatureStateResponse,
            Map<String, dynamic>
          >(state, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appdevexperience: pulumi.decodeObjectInput(
        map['appdevexperience'],
        AppDevExperienceFeatureStateResponse.fromMap,
      ),
      clusterupgrade: pulumi.decodeObjectInput(
        map['clusterupgrade'],
        ClusterUpgradeFleetStateResponse.fromMap,
      ),
      fleetobservability: pulumi.decodeObjectInput(
        map['fleetobservability'],
        FleetObservabilityFeatureStateResponse.fromMap,
      ),
      state: pulumi.decodeObjectInput(
        map['state'],
        FeatureStateResponse.fromMap,
      ),
    );
  }
}
