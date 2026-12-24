// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'anthos_observability_feature_spec_response.dart';
import 'cloud_audit_logging_feature_spec_response.dart';
import 'cluster_upgrade_fleet_spec_response_gkehub_v1alpha.dart';
import 'feature_spec_response.dart';
import 'fleet_observability_feature_spec_response_gkehub_v1alpha.dart';
import 'multi_cluster_ingress_feature_spec_response_gkehub_v1alpha.dart';
import 'namespace_actuation_feature_spec_response.dart';

/// CommonFeatureSpec contains Hub-wide configuration information
class const CommonFeatureSpecResponseGkehubV1alpha({
  /// Anthos Observability spec
  required final pulumi.Input<AnthosObservabilityFeatureSpecResponse>
  anthosobservability,

  /// Appdevexperience specific spec.
  required final pulumi.Input<Map<String, dynamic>> appdevexperience,

  /// Cloud Audit Logging-specific spec.
  required final pulumi.Input<CloudAuditLoggingFeatureSpecResponse>
  cloudauditlogging,

  /// ClusterUpgrade (fleet-based) feature spec.
  required final pulumi.Input<ClusterUpgradeFleetSpecResponseGkehubV1alpha>
  clusterupgrade,

  /// FleetObservability feature spec.
  required final pulumi.Input<
    FleetObservabilityFeatureSpecResponseGkehubV1alpha
  >
  fleetobservability,

  /// Multicluster Ingress-specific spec.
  required final pulumi.Input<
    MultiClusterIngressFeatureSpecResponseGkehubV1alpha
  >
  multiclusteringress,

  /// Namespace Actuation feature spec
  required final pulumi.Input<NamespaceActuationFeatureSpecResponse>
  namespaceactuation,

  /// Workload Certificate spec.
  required final pulumi.Input<FeatureSpecResponse> workloadcertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anthosobservability':
          pulumi.Input.mapInputValue<
            AnthosObservabilityFeatureSpecResponse,
            Map<String, dynamic>
          >(anthosobservability, (value) => value.toMap()),
      'appdevexperience': appdevexperience,
      'cloudauditlogging':
          pulumi.Input.mapInputValue<
            CloudAuditLoggingFeatureSpecResponse,
            Map<String, dynamic>
          >(cloudauditlogging, (value) => value.toMap()),
      'clusterupgrade':
          pulumi.Input.mapInputValue<
            ClusterUpgradeFleetSpecResponseGkehubV1alpha,
            Map<String, dynamic>
          >(clusterupgrade, (value) => value.toMap()),
      'fleetobservability':
          pulumi.Input.mapInputValue<
            FleetObservabilityFeatureSpecResponseGkehubV1alpha,
            Map<String, dynamic>
          >(fleetobservability, (value) => value.toMap()),
      'multiclusteringress':
          pulumi.Input.mapInputValue<
            MultiClusterIngressFeatureSpecResponseGkehubV1alpha,
            Map<String, dynamic>
          >(multiclusteringress, (value) => value.toMap()),
      'namespaceactuation':
          pulumi.Input.mapInputValue<
            NamespaceActuationFeatureSpecResponse,
            Map<String, dynamic>
          >(namespaceactuation, (value) => value.toMap()),
      'workloadcertificate':
          pulumi.Input.mapInputValue<FeatureSpecResponse, Map<String, dynamic>>(
            workloadcertificate,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anthosobservability: pulumi.decodeObjectInput(
        map['anthosobservability'],
        AnthosObservabilityFeatureSpecResponse.fromMap,
      ),
      appdevexperience: pulumi.decodeInput(
        map['appdevexperience'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cloudauditlogging: pulumi.decodeObjectInput(
        map['cloudauditlogging'],
        CloudAuditLoggingFeatureSpecResponse.fromMap,
      ),
      clusterupgrade: pulumi.decodeObjectInput(
        map['clusterupgrade'],
        ClusterUpgradeFleetSpecResponseGkehubV1alpha.fromMap,
      ),
      fleetobservability: pulumi.decodeObjectInput(
        map['fleetobservability'],
        FleetObservabilityFeatureSpecResponseGkehubV1alpha.fromMap,
      ),
      multiclusteringress: pulumi.decodeObjectInput(
        map['multiclusteringress'],
        MultiClusterIngressFeatureSpecResponseGkehubV1alpha.fromMap,
      ),
      namespaceactuation: pulumi.decodeObjectInput(
        map['namespaceactuation'],
        NamespaceActuationFeatureSpecResponse.fromMap,
      ),
      workloadcertificate: pulumi.decodeObjectInput(
        map['workloadcertificate'],
        FeatureSpecResponse.fromMap,
      ),
    );
  }
}
