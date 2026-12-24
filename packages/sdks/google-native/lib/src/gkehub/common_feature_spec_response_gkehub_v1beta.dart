// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'anthos_observability_feature_spec_response_gkehub_v1beta.dart';
import 'cluster_upgrade_fleet_spec_response_gkehub_v1beta.dart';
import 'fleet_observability_feature_spec_response_gkehub_v1beta.dart';
import 'multi_cluster_ingress_feature_spec_response_gkehub_v1beta.dart';

/// CommonFeatureSpec contains Hub-wide configuration information
class const CommonFeatureSpecResponseGkehubV1beta({
  /// Anthos Observability spec
  required final pulumi.Input<
    AnthosObservabilityFeatureSpecResponseGkehubV1beta
  >
  anthosobservability,

  /// Appdevexperience specific spec.
  required final pulumi.Input<Map<String, dynamic>> appdevexperience,

  /// ClusterUpgrade (fleet-based) feature spec.
  required final pulumi.Input<ClusterUpgradeFleetSpecResponseGkehubV1beta>
  clusterupgrade,

  /// FleetObservability feature spec.
  required final pulumi.Input<FleetObservabilityFeatureSpecResponseGkehubV1beta>
  fleetobservability,

  /// Multicluster Ingress-specific spec.
  required final pulumi.Input<
    MultiClusterIngressFeatureSpecResponseGkehubV1beta
  >
  multiclusteringress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anthosobservability':
          pulumi.Input.mapInputValue<
            AnthosObservabilityFeatureSpecResponseGkehubV1beta,
            Map<String, dynamic>
          >(anthosobservability, (value) => value.toMap()),
      'appdevexperience': appdevexperience,
      'clusterupgrade':
          pulumi.Input.mapInputValue<
            ClusterUpgradeFleetSpecResponseGkehubV1beta,
            Map<String, dynamic>
          >(clusterupgrade, (value) => value.toMap()),
      'fleetobservability':
          pulumi.Input.mapInputValue<
            FleetObservabilityFeatureSpecResponseGkehubV1beta,
            Map<String, dynamic>
          >(fleetobservability, (value) => value.toMap()),
      'multiclusteringress':
          pulumi.Input.mapInputValue<
            MultiClusterIngressFeatureSpecResponseGkehubV1beta,
            Map<String, dynamic>
          >(multiclusteringress, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anthosobservability: pulumi.decodeObjectInput(
        map['anthosobservability'],
        AnthosObservabilityFeatureSpecResponseGkehubV1beta.fromMap,
      ),
      appdevexperience: pulumi.decodeInput(
        map['appdevexperience'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      clusterupgrade: pulumi.decodeObjectInput(
        map['clusterupgrade'],
        ClusterUpgradeFleetSpecResponseGkehubV1beta.fromMap,
      ),
      fleetobservability: pulumi.decodeObjectInput(
        map['fleetobservability'],
        FleetObservabilityFeatureSpecResponseGkehubV1beta.fromMap,
      ),
      multiclusteringress: pulumi.decodeObjectInput(
        map['multiclusteringress'],
        MultiClusterIngressFeatureSpecResponseGkehubV1beta.fromMap,
      ),
    );
  }
}
