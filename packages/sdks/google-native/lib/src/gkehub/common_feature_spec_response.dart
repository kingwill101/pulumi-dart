// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_upgrade_fleet_spec_response.dart';
import 'fleet_observability_feature_spec_response.dart';
import 'multi_cluster_ingress_feature_spec_response.dart';

/// CommonFeatureSpec contains Hub-wide configuration information
class const CommonFeatureSpecResponse({
  /// Appdevexperience specific spec.
  required final pulumi.Input<Map<String, dynamic>> appdevexperience,

  /// ClusterUpgrade (fleet-based) feature spec.
  required final pulumi.Input<ClusterUpgradeFleetSpecResponse> clusterupgrade,

  /// FleetObservability feature spec.
  required final pulumi.Input<FleetObservabilityFeatureSpecResponse>
  fleetobservability,

  /// Multicluster Ingress-specific spec.
  required final pulumi.Input<MultiClusterIngressFeatureSpecResponse>
  multiclusteringress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appdevexperience': appdevexperience,
      'clusterupgrade':
          pulumi.Input.mapInputValue<
            ClusterUpgradeFleetSpecResponse,
            Map<String, dynamic>
          >(clusterupgrade, (value) => value.toMap()),
      'fleetobservability':
          pulumi.Input.mapInputValue<
            FleetObservabilityFeatureSpecResponse,
            Map<String, dynamic>
          >(fleetobservability, (value) => value.toMap()),
      'multiclusteringress':
          pulumi.Input.mapInputValue<
            MultiClusterIngressFeatureSpecResponse,
            Map<String, dynamic>
          >(multiclusteringress, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appdevexperience: pulumi.decodeInput(
        map['appdevexperience'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      clusterupgrade: pulumi.decodeObjectInput(
        map['clusterupgrade'],
        ClusterUpgradeFleetSpecResponse.fromMap,
      ),
      fleetobservability: pulumi.decodeObjectInput(
        map['fleetobservability'],
        FleetObservabilityFeatureSpecResponse.fromMap,
      ),
      multiclusteringress: pulumi.decodeObjectInput(
        map['multiclusteringress'],
        MultiClusterIngressFeatureSpecResponse.fromMap,
      ),
    );
  }
}
