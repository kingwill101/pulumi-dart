// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'anthos_observability_feature_spec_gkehub_v1beta.dart';
import 'cluster_upgrade_fleet_spec_gkehub_v1beta.dart';
import 'fleet_observability_feature_spec_gkehub_v1beta.dart';
import 'multi_cluster_ingress_feature_spec_gkehub_v1beta.dart';

/// CommonFeatureSpec contains Hub-wide configuration information
class const CommonFeatureSpecGkehubV1beta({
  /// Anthos Observability spec
  final pulumi.Input<AnthosObservabilityFeatureSpecGkehubV1beta?>?
  anthosobservability,

  /// Appdevexperience specific spec.
  final pulumi.Input<Map<String, dynamic>?>? appdevexperience,

  /// ClusterUpgrade (fleet-based) feature spec.
  final pulumi.Input<ClusterUpgradeFleetSpecGkehubV1beta?>? clusterupgrade,

  /// FleetObservability feature spec.
  final pulumi.Input<FleetObservabilityFeatureSpecGkehubV1beta?>?
  fleetobservability,

  /// Multicluster Ingress-specific spec.
  final pulumi.Input<MultiClusterIngressFeatureSpecGkehubV1beta?>?
  multiclusteringress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anthosobservability':
          ?pulumi.Input.mapOptionalInputValue<
            AnthosObservabilityFeatureSpecGkehubV1beta,
            Map<String, dynamic>
          >(anthosobservability, (value) => value.toMap()),
      'appdevexperience': ?appdevexperience,
      'clusterupgrade':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterUpgradeFleetSpecGkehubV1beta,
            Map<String, dynamic>
          >(clusterupgrade, (value) => value.toMap()),
      'fleetobservability':
          ?pulumi.Input.mapOptionalInputValue<
            FleetObservabilityFeatureSpecGkehubV1beta,
            Map<String, dynamic>
          >(fleetobservability, (value) => value.toMap()),
      'multiclusteringress':
          ?pulumi.Input.mapOptionalInputValue<
            MultiClusterIngressFeatureSpecGkehubV1beta,
            Map<String, dynamic>
          >(multiclusteringress, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anthosobservability: pulumi.decodeOptionalObjectInput(
        map['anthosobservability'],
        AnthosObservabilityFeatureSpecGkehubV1beta.fromMap,
      ),
      appdevexperience: pulumi.decodeOptionalInput(
        map['appdevexperience'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      clusterupgrade: pulumi.decodeOptionalObjectInput(
        map['clusterupgrade'],
        ClusterUpgradeFleetSpecGkehubV1beta.fromMap,
      ),
      fleetobservability: pulumi.decodeOptionalObjectInput(
        map['fleetobservability'],
        FleetObservabilityFeatureSpecGkehubV1beta.fromMap,
      ),
      multiclusteringress: pulumi.decodeOptionalObjectInput(
        map['multiclusteringress'],
        MultiClusterIngressFeatureSpecGkehubV1beta.fromMap,
      ),
    );
  }
}
