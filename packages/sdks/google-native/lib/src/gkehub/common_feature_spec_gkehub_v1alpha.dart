// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'anthos_observability_feature_spec.dart';
import 'cloud_audit_logging_feature_spec.dart';
import 'cluster_upgrade_fleet_spec_gkehub_v1alpha.dart';
import 'feature_spec.dart';
import 'fleet_observability_feature_spec_gkehub_v1alpha.dart';
import 'multi_cluster_ingress_feature_spec_gkehub_v1alpha.dart';
import 'namespace_actuation_feature_spec.dart';

/// CommonFeatureSpec contains Hub-wide configuration information
class const CommonFeatureSpecGkehubV1alpha({
  /// Anthos Observability spec
  final pulumi.Input<AnthosObservabilityFeatureSpec?>? anthosobservability,

  /// Appdevexperience specific spec.
  final pulumi.Input<Map<String, dynamic>?>? appdevexperience,

  /// Cloud Audit Logging-specific spec.
  final pulumi.Input<CloudAuditLoggingFeatureSpec?>? cloudauditlogging,

  /// ClusterUpgrade (fleet-based) feature spec.
  final pulumi.Input<ClusterUpgradeFleetSpecGkehubV1alpha?>? clusterupgrade,

  /// FleetObservability feature spec.
  final pulumi.Input<FleetObservabilityFeatureSpecGkehubV1alpha?>?
  fleetobservability,

  /// Multicluster Ingress-specific spec.
  final pulumi.Input<MultiClusterIngressFeatureSpecGkehubV1alpha?>?
  multiclusteringress,

  /// Namespace Actuation feature spec
  final pulumi.Input<NamespaceActuationFeatureSpec?>? namespaceactuation,

  /// Workload Certificate spec.
  final pulumi.Input<FeatureSpec?>? workloadcertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anthosobservability':
          ?pulumi.Input.mapOptionalInputValue<
            AnthosObservabilityFeatureSpec,
            Map<String, dynamic>
          >(anthosobservability, (value) => value.toMap()),
      'appdevexperience': ?appdevexperience,
      'cloudauditlogging':
          ?pulumi.Input.mapOptionalInputValue<
            CloudAuditLoggingFeatureSpec,
            Map<String, dynamic>
          >(cloudauditlogging, (value) => value.toMap()),
      'clusterupgrade':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterUpgradeFleetSpecGkehubV1alpha,
            Map<String, dynamic>
          >(clusterupgrade, (value) => value.toMap()),
      'fleetobservability':
          ?pulumi.Input.mapOptionalInputValue<
            FleetObservabilityFeatureSpecGkehubV1alpha,
            Map<String, dynamic>
          >(fleetobservability, (value) => value.toMap()),
      'multiclusteringress':
          ?pulumi.Input.mapOptionalInputValue<
            MultiClusterIngressFeatureSpecGkehubV1alpha,
            Map<String, dynamic>
          >(multiclusteringress, (value) => value.toMap()),
      'namespaceactuation':
          ?pulumi.Input.mapOptionalInputValue<
            NamespaceActuationFeatureSpec,
            Map<String, dynamic>
          >(namespaceactuation, (value) => value.toMap()),
      'workloadcertificate':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureSpec,
            Map<String, dynamic>
          >(workloadcertificate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anthosobservability: pulumi.decodeOptionalObjectInput(
        map['anthosobservability'],
        AnthosObservabilityFeatureSpec.fromMap,
      ),
      appdevexperience: pulumi.decodeOptionalInput(
        map['appdevexperience'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cloudauditlogging: pulumi.decodeOptionalObjectInput(
        map['cloudauditlogging'],
        CloudAuditLoggingFeatureSpec.fromMap,
      ),
      clusterupgrade: pulumi.decodeOptionalObjectInput(
        map['clusterupgrade'],
        ClusterUpgradeFleetSpecGkehubV1alpha.fromMap,
      ),
      fleetobservability: pulumi.decodeOptionalObjectInput(
        map['fleetobservability'],
        FleetObservabilityFeatureSpecGkehubV1alpha.fromMap,
      ),
      multiclusteringress: pulumi.decodeOptionalObjectInput(
        map['multiclusteringress'],
        MultiClusterIngressFeatureSpecGkehubV1alpha.fromMap,
      ),
      namespaceactuation: pulumi.decodeOptionalObjectInput(
        map['namespaceactuation'],
        NamespaceActuationFeatureSpec.fromMap,
      ),
      workloadcertificate: pulumi.decodeOptionalObjectInput(
        map['workloadcertificate'],
        FeatureSpec.fromMap,
      ),
    );
  }
}
