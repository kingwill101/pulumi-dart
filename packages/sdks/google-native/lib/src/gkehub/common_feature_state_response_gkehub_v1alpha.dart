// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_dev_experience_feature_state_response_gkehub_v1alpha.dart';
import 'cluster_upgrade_fleet_state_response_gkehub_v1alpha.dart';
import 'feature_state_response_gkehub_v1alpha.dart';
import 'fleet_observability_feature_state_response_gkehub_v1alpha.dart';
import 'service_mesh_feature_state_response.dart';

/// CommonFeatureState contains Hub-wide Feature status information.
class const CommonFeatureStateResponseGkehubV1alpha({
  /// Appdevexperience specific state.
  required final pulumi.Input<AppDevExperienceFeatureStateResponseGkehubV1alpha>
  appdevexperience,

  /// ClusterUpgrade fleet-level state.
  required final pulumi.Input<ClusterUpgradeFleetStateResponseGkehubV1alpha>
  clusterupgrade,

  /// FleetObservability feature state.
  required final pulumi.Input<
    FleetObservabilityFeatureStateResponseGkehubV1alpha
  >
  fleetobservability,

  /// Namespace Actuation feature state.
  required final pulumi.Input<Map<String, dynamic>> namespaceactuation,

  /// Service Mesh-specific state.
  required final pulumi.Input<ServiceMeshFeatureStateResponse> servicemesh,

  /// The "running state" of the Feature in this Hub.
  required final pulumi.Input<FeatureStateResponseGkehubV1alpha> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appdevexperience':
          pulumi.Input.mapInputValue<
            AppDevExperienceFeatureStateResponseGkehubV1alpha,
            Map<String, dynamic>
          >(appdevexperience, (value) => value.toMap()),
      'clusterupgrade':
          pulumi.Input.mapInputValue<
            ClusterUpgradeFleetStateResponseGkehubV1alpha,
            Map<String, dynamic>
          >(clusterupgrade, (value) => value.toMap()),
      'fleetobservability':
          pulumi.Input.mapInputValue<
            FleetObservabilityFeatureStateResponseGkehubV1alpha,
            Map<String, dynamic>
          >(fleetobservability, (value) => value.toMap()),
      'namespaceactuation': namespaceactuation,
      'servicemesh':
          pulumi.Input.mapInputValue<
            ServiceMeshFeatureStateResponse,
            Map<String, dynamic>
          >(servicemesh, (value) => value.toMap()),
      'state':
          pulumi.Input.mapInputValue<
            FeatureStateResponseGkehubV1alpha,
            Map<String, dynamic>
          >(state, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appdevexperience: pulumi.decodeObjectInput(
        map['appdevexperience'],
        AppDevExperienceFeatureStateResponseGkehubV1alpha.fromMap,
      ),
      clusterupgrade: pulumi.decodeObjectInput(
        map['clusterupgrade'],
        ClusterUpgradeFleetStateResponseGkehubV1alpha.fromMap,
      ),
      fleetobservability: pulumi.decodeObjectInput(
        map['fleetobservability'],
        FleetObservabilityFeatureStateResponseGkehubV1alpha.fromMap,
      ),
      namespaceactuation: pulumi.decodeInput(
        map['namespaceactuation'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      servicemesh: pulumi.decodeObjectInput(
        map['servicemesh'],
        ServiceMeshFeatureStateResponse.fromMap,
      ),
      state: pulumi.decodeObjectInput(
        map['state'],
        FeatureStateResponseGkehubV1alpha.fromMap,
      ),
    );
  }
}
