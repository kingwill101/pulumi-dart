// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_upgrade_fleet_spec.dart';
import 'fleet_observability_feature_spec.dart';
import 'multi_cluster_ingress_feature_spec.dart';

/// CommonFeatureSpec contains Hub-wide configuration information
class const CommonFeatureSpec({
  /// Appdevexperience specific spec.
  final pulumi.Input<Map<String, dynamic>?>? appdevexperience,

  /// ClusterUpgrade (fleet-based) feature spec.
  final pulumi.Input<ClusterUpgradeFleetSpec?>? clusterupgrade,

  /// FleetObservability feature spec.
  final pulumi.Input<FleetObservabilityFeatureSpec?>? fleetobservability,

  /// Multicluster Ingress-specific spec.
  final pulumi.Input<MultiClusterIngressFeatureSpec?>? multiclusteringress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appdevexperience': ?appdevexperience,
      'clusterupgrade':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterUpgradeFleetSpec,
            Map<String, dynamic>
          >(clusterupgrade, (value) => value.toMap()),
      'fleetobservability':
          ?pulumi.Input.mapOptionalInputValue<
            FleetObservabilityFeatureSpec,
            Map<String, dynamic>
          >(fleetobservability, (value) => value.toMap()),
      'multiclusteringress':
          ?pulumi.Input.mapOptionalInputValue<
            MultiClusterIngressFeatureSpec,
            Map<String, dynamic>
          >(multiclusteringress, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appdevexperience: pulumi.decodeOptionalInput(
        map['appdevexperience'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      clusterupgrade: pulumi.decodeOptionalObjectInput(
        map['clusterupgrade'],
        ClusterUpgradeFleetSpec.fromMap,
      ),
      fleetobservability: pulumi.decodeOptionalObjectInput(
        map['fleetobservability'],
        FleetObservabilityFeatureSpec.fromMap,
      ),
      multiclusteringress: pulumi.decodeOptionalObjectInput(
        map['multiclusteringress'],
        MultiClusterIngressFeatureSpec.fromMap,
      ),
    );
  }
}
