// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_dev_experience_feature_state_response_gkehub_v1beta.dart';
import 'cluster_upgrade_fleet_state_response_gkehub_v1beta.dart';
import 'feature_state_response_gkehub_v1beta.dart';
import 'fleet_observability_feature_state_response_gkehub_v1beta.dart';

/// CommonFeatureState contains Hub-wide Feature status information.
class const CommonFeatureStateResponseGkehubV1beta({
  /// Appdevexperience specific state.
  required final pulumi.Input<AppDevExperienceFeatureStateResponseGkehubV1beta>
  appdevexperience,

  /// ClusterUpgrade fleet-level state.
  required final pulumi.Input<ClusterUpgradeFleetStateResponseGkehubV1beta>
  clusterupgrade,

  /// FleetObservability feature state.
  required final pulumi.Input<
    FleetObservabilityFeatureStateResponseGkehubV1beta
  >
  fleetobservability,

  /// The "running state" of the Feature in this Hub.
  required final pulumi.Input<FeatureStateResponseGkehubV1beta> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appdevexperience':
          pulumi.Input.mapInputValue<
            AppDevExperienceFeatureStateResponseGkehubV1beta,
            Map<String, dynamic>
          >(appdevexperience, (value) => value.toMap()),
      'clusterupgrade':
          pulumi.Input.mapInputValue<
            ClusterUpgradeFleetStateResponseGkehubV1beta,
            Map<String, dynamic>
          >(clusterupgrade, (value) => value.toMap()),
      'fleetobservability':
          pulumi.Input.mapInputValue<
            FleetObservabilityFeatureStateResponseGkehubV1beta,
            Map<String, dynamic>
          >(fleetobservability, (value) => value.toMap()),
      'state':
          pulumi.Input.mapInputValue<
            FeatureStateResponseGkehubV1beta,
            Map<String, dynamic>
          >(state, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appdevexperience: pulumi.decodeObjectInput(
        map['appdevexperience'],
        AppDevExperienceFeatureStateResponseGkehubV1beta.fromMap,
      ),
      clusterupgrade: pulumi.decodeObjectInput(
        map['clusterupgrade'],
        ClusterUpgradeFleetStateResponseGkehubV1beta.fromMap,
      ),
      fleetobservability: pulumi.decodeObjectInput(
        map['fleetobservability'],
        FleetObservabilityFeatureStateResponseGkehubV1beta.fromMap,
      ),
      state: pulumi.decodeObjectInput(
        map['state'],
        FeatureStateResponseGkehubV1beta.fromMap,
      ),
    );
  }
}
