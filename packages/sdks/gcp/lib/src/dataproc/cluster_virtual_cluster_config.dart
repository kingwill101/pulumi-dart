// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_virtual_cluster_config_auxiliary_services_config.dart';
import 'cluster_virtual_cluster_config_kubernetes_cluster_config.dart';

class const ClusterVirtualClusterConfig({
  /// Configuration of auxiliary services used by this cluster.
  /// Structure defined below.
  final pulumi.Input<ClusterVirtualClusterConfigAuxiliaryServicesConfig?>?
  auxiliaryServicesConfig,

  /// The configuration for running the Dataproc cluster on Kubernetes.
  /// Structure defined below.
  /// - - -
  final pulumi.Input<ClusterVirtualClusterConfigKubernetesClusterConfig?>?
  kubernetesClusterConfig,

  /// The Cloud Storage staging bucket used to stage files,
  /// such as Hadoop jars, between client machines and the cluster.
  /// Note: If you don't explicitly specify a `stagingBucket`
  /// then GCP will auto create / assign one for you. However, you are not guaranteed
  /// an auto generated bucket which is solely dedicated to your cluster; it may be shared
  /// with other clusters in the same region/zone also choosing to use the auto generation
  /// option.
  final pulumi.Input<String?>? stagingBucket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auxiliaryServicesConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterVirtualClusterConfigAuxiliaryServicesConfig,
            Map<String, dynamic>
          >(auxiliaryServicesConfig, (value) => value.toMap()),
      'kubernetesClusterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterVirtualClusterConfigKubernetesClusterConfig,
            Map<String, dynamic>
          >(kubernetesClusterConfig, (value) => value.toMap()),
      'stagingBucket': ?stagingBucket,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auxiliaryServicesConfig: pulumi.decodeOptionalObjectInput(
        map['auxiliaryServicesConfig'],
        ClusterVirtualClusterConfigAuxiliaryServicesConfig.fromMap,
      ),
      kubernetesClusterConfig: pulumi.decodeOptionalObjectInput(
        map['kubernetesClusterConfig'],
        ClusterVirtualClusterConfigKubernetesClusterConfig.fromMap,
      ),
      stagingBucket: pulumi.decodeOptionalInput(
        map['stagingBucket'],
        pulumi.decodeString,
      ),
    );
  }
}
