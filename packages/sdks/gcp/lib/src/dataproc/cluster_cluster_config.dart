// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_cluster_config_autoscaling_config.dart';
import 'cluster_cluster_config_auxiliary_node_group.dart';
import 'cluster_cluster_config_dataproc_metric_config.dart';
import 'cluster_cluster_config_encryption_config.dart';
import 'cluster_cluster_config_endpoint_config.dart';
import 'cluster_cluster_config_gce_cluster_config.dart';
import 'cluster_cluster_config_initialization_action.dart';
import 'cluster_cluster_config_lifecycle_config.dart';
import 'cluster_cluster_config_master_config.dart';
import 'cluster_cluster_config_master_flexible_config.dart';
import 'cluster_cluster_config_metastore_config.dart';
import 'cluster_cluster_config_preemptible_worker_config.dart';
import 'cluster_cluster_config_secondary_worker_flexible_config.dart';
import 'cluster_cluster_config_security_config.dart';
import 'cluster_cluster_config_software_config.dart';
import 'cluster_cluster_config_worker_config.dart';
import 'cluster_cluster_config_worker_flexible_config.dart';

class const ClusterClusterConfig({
  /// The autoscaling policy config associated with the cluster.
  /// Note that once set, if `autoscalingConfig` is the only field set in `clusterConfig`, it can
  /// only be removed by setting `policyUri = ""`, rather than removing the whole block.
  /// Structure defined below.
  final pulumi.Input<ClusterClusterConfigAutoscalingConfig?>? autoscalingConfig,

  /// A Dataproc NodeGroup resource is a group of Dataproc cluster nodes that execute an assigned role.
  /// Structure defined below.
  final pulumi.Input<List<ClusterClusterConfigAuxiliaryNodeGroup>?>?
  auxiliaryNodeGroups,

  /// The name of the cloud storage bucket ultimately used to house the staging data
  /// for the cluster. If `stagingBucket` is specified, it will contain this value, otherwise
  /// it will be the auto generated name.
  final pulumi.Input<String?>? bucket,

  /// The tier of the cluster.
  final pulumi.Input<String?>? clusterTier,

  /// The type of the cluster.
  final pulumi.Input<String?>? clusterType,

  /// The Compute Engine accelerator (GPU) configuration for these instances. Can be specified multiple times.
  /// Structure defined below.
  final pulumi.Input<ClusterClusterConfigDataprocMetricConfig?>?
  dataprocMetricConfig,

  /// The Customer managed encryption keys settings for the cluster.
  /// Structure defined below.
  final pulumi.Input<ClusterClusterConfigEncryptionConfig?>? encryptionConfig,

  /// The config settings for port access on the cluster.
  /// Structure defined below.
  final pulumi.Input<ClusterClusterConfigEndpointConfig?>? endpointConfig,

  /// The cluster engine.
  final pulumi.Input<String?>? engine,

  /// Common config settings for resources of Google Compute Engine cluster
  /// instances, applicable to all instances in the cluster. Structure defined below.
  final pulumi.Input<ClusterClusterConfigGceClusterConfig?>? gceClusterConfig,

  /// Commands to execute on each node after config is completed.
  /// You can specify multiple versions of these. Structure defined below.
  final pulumi.Input<List<ClusterClusterConfigInitializationAction>?>?
  initializationActions,

  /// The settings for auto deletion cluster schedule.
  /// Structure defined below.
  final pulumi.Input<ClusterClusterConfigLifecycleConfig?>? lifecycleConfig,

  /// The Google Compute Engine config settings for the master instances
  /// in a cluster. Structure defined below.
  final pulumi.Input<ClusterClusterConfigMasterConfig?>? masterConfig,

  /// The configuration for the master flexible instance group
  /// in High Obtainability (HO) mode. Mutually exclusive with `masterConfig` and `gce_cluster_config.zone`.
  /// Required whenever `workerFlexibleConfig` or `secondaryWorkerFlexibleConfig` is specified.
  /// Structure defined below.
  final pulumi.Input<ClusterClusterConfigMasterFlexibleConfig?>?
  masterFlexibleConfig,

  /// The config setting for metastore service with the cluster.
  /// Structure defined below.
  /// - - -
  final pulumi.Input<ClusterClusterConfigMetastoreConfig?>? metastoreConfig,

  /// The Google Compute Engine config settings for the additional
  /// instances in a cluster. Structure defined below.
  /// * **NOTE** : `preemptibleWorkerConfig` is
  /// an alias for the api's [secondaryWorkerConfig](https://cloud.google.com/dataproc/docs/reference/rest/v1/ClusterConfig#InstanceGroupConfig). The name doesn't necessarily mean it is preemptible and is named as
  /// such for legacy/compatibility reasons.
  final pulumi.Input<ClusterClusterConfigPreemptibleWorkerConfig?>?
  preemptibleWorkerConfig,

  /// The configuration for the secondary worker flexible
  /// instance group in High Obtainability (HO) mode. Mutually exclusive with `preemptibleWorkerConfig` and
  /// `gce_cluster_config.zone`. Requires `masterFlexibleConfig`.
  /// Structure defined below.
  final pulumi.Input<ClusterClusterConfigSecondaryWorkerFlexibleConfig?>?
  secondaryWorkerFlexibleConfig,

  /// Security related configuration. Structure defined below.
  final pulumi.Input<ClusterClusterConfigSecurityConfig?>? securityConfig,

  /// The config settings for software inside the cluster.
  /// Structure defined below.
  final pulumi.Input<ClusterClusterConfigSoftwareConfig?>? softwareConfig,

  /// The Cloud Storage staging bucket used to stage files,
  /// such as Hadoop jars, between client machines and the cluster.
  /// Note: If you don't explicitly specify a `stagingBucket`
  /// then GCP will auto create / assign one for you. However, you are not guaranteed
  /// an auto generated bucket which is solely dedicated to your cluster; it may be shared
  /// with other clusters in the same region/zone also choosing to use the auto generation
  /// option.
  final pulumi.Input<String?>? stagingBucket,

  /// The Cloud Storage temp bucket used to store ephemeral cluster
  /// and jobs data, such as Spark and MapReduce history files.
  /// Note: If you don't explicitly specify a `tempBucket` then GCP will auto create / assign one for you.
  final pulumi.Input<String?>? tempBucket,

  /// The Google Compute Engine config settings for the worker instances
  /// in a cluster. Structure defined below.
  final pulumi.Input<ClusterClusterConfigWorkerConfig?>? workerConfig,

  /// The configuration for the worker flexible instance group
  /// in High Obtainability (HO) mode. Mutually exclusive with `workerConfig` and `gce_cluster_config.zone`.
  /// Requires `masterFlexibleConfig`. Structure defined below.
  final pulumi.Input<ClusterClusterConfigWorkerFlexibleConfig?>?
  workerFlexibleConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigAutoscalingConfig,
            Map<String, dynamic>
          >(autoscalingConfig, (value) => value.toMap()),
      'auxiliaryNodeGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterClusterConfigAuxiliaryNodeGroup>,
            List<Map<String, dynamic>>
          >(
            auxiliaryNodeGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterClusterConfigAuxiliaryNodeGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bucket': ?bucket,
      'clusterTier': ?clusterTier,
      'clusterType': ?clusterType,
      'dataprocMetricConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigDataprocMetricConfig,
            Map<String, dynamic>
          >(dataprocMetricConfig, (value) => value.toMap()),
      'encryptionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigEncryptionConfig,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'endpointConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigEndpointConfig,
            Map<String, dynamic>
          >(endpointConfig, (value) => value.toMap()),
      'engine': ?engine,
      'gceClusterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigGceClusterConfig,
            Map<String, dynamic>
          >(gceClusterConfig, (value) => value.toMap()),
      'initializationActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterClusterConfigInitializationAction>,
            List<Map<String, dynamic>>
          >(
            initializationActions,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterClusterConfigInitializationAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lifecycleConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigLifecycleConfig,
            Map<String, dynamic>
          >(lifecycleConfig, (value) => value.toMap()),
      'masterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigMasterConfig,
            Map<String, dynamic>
          >(masterConfig, (value) => value.toMap()),
      'masterFlexibleConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigMasterFlexibleConfig,
            Map<String, dynamic>
          >(masterFlexibleConfig, (value) => value.toMap()),
      'metastoreConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigMetastoreConfig,
            Map<String, dynamic>
          >(metastoreConfig, (value) => value.toMap()),
      'preemptibleWorkerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigPreemptibleWorkerConfig,
            Map<String, dynamic>
          >(preemptibleWorkerConfig, (value) => value.toMap()),
      'secondaryWorkerFlexibleConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigSecondaryWorkerFlexibleConfig,
            Map<String, dynamic>
          >(secondaryWorkerFlexibleConfig, (value) => value.toMap()),
      'securityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigSecurityConfig,
            Map<String, dynamic>
          >(securityConfig, (value) => value.toMap()),
      'softwareConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigSoftwareConfig,
            Map<String, dynamic>
          >(softwareConfig, (value) => value.toMap()),
      'stagingBucket': ?stagingBucket,
      'tempBucket': ?tempBucket,
      'workerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigWorkerConfig,
            Map<String, dynamic>
          >(workerConfig, (value) => value.toMap()),
      'workerFlexibleConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigWorkerFlexibleConfig,
            Map<String, dynamic>
          >(workerFlexibleConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingConfig: pulumi.decodeOptionalObjectInput(
        map['autoscalingConfig'],
        ClusterClusterConfigAutoscalingConfig.fromMap,
      ),
      auxiliaryNodeGroups: pulumi.decodeOptionalInput(
        map['auxiliaryNodeGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterClusterConfigAuxiliaryNodeGroup.fromMap,
        ),
      ),
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      clusterTier: pulumi.decodeOptionalInput(
        map['clusterTier'],
        pulumi.decodeString,
      ),
      clusterType: pulumi.decodeOptionalInput(
        map['clusterType'],
        pulumi.decodeString,
      ),
      dataprocMetricConfig: pulumi.decodeOptionalObjectInput(
        map['dataprocMetricConfig'],
        ClusterClusterConfigDataprocMetricConfig.fromMap,
      ),
      encryptionConfig: pulumi.decodeOptionalObjectInput(
        map['encryptionConfig'],
        ClusterClusterConfigEncryptionConfig.fromMap,
      ),
      endpointConfig: pulumi.decodeOptionalObjectInput(
        map['endpointConfig'],
        ClusterClusterConfigEndpointConfig.fromMap,
      ),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      gceClusterConfig: pulumi.decodeOptionalObjectInput(
        map['gceClusterConfig'],
        ClusterClusterConfigGceClusterConfig.fromMap,
      ),
      initializationActions: pulumi.decodeOptionalInput(
        map['initializationActions'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterClusterConfigInitializationAction.fromMap,
        ),
      ),
      lifecycleConfig: pulumi.decodeOptionalObjectInput(
        map['lifecycleConfig'],
        ClusterClusterConfigLifecycleConfig.fromMap,
      ),
      masterConfig: pulumi.decodeOptionalObjectInput(
        map['masterConfig'],
        ClusterClusterConfigMasterConfig.fromMap,
      ),
      masterFlexibleConfig: pulumi.decodeOptionalObjectInput(
        map['masterFlexibleConfig'],
        ClusterClusterConfigMasterFlexibleConfig.fromMap,
      ),
      metastoreConfig: pulumi.decodeOptionalObjectInput(
        map['metastoreConfig'],
        ClusterClusterConfigMetastoreConfig.fromMap,
      ),
      preemptibleWorkerConfig: pulumi.decodeOptionalObjectInput(
        map['preemptibleWorkerConfig'],
        ClusterClusterConfigPreemptibleWorkerConfig.fromMap,
      ),
      secondaryWorkerFlexibleConfig: pulumi.decodeOptionalObjectInput(
        map['secondaryWorkerFlexibleConfig'],
        ClusterClusterConfigSecondaryWorkerFlexibleConfig.fromMap,
      ),
      securityConfig: pulumi.decodeOptionalObjectInput(
        map['securityConfig'],
        ClusterClusterConfigSecurityConfig.fromMap,
      ),
      softwareConfig: pulumi.decodeOptionalObjectInput(
        map['softwareConfig'],
        ClusterClusterConfigSoftwareConfig.fromMap,
      ),
      stagingBucket: pulumi.decodeOptionalInput(
        map['stagingBucket'],
        pulumi.decodeString,
      ),
      tempBucket: pulumi.decodeOptionalInput(
        map['tempBucket'],
        pulumi.decodeString,
      ),
      workerConfig: pulumi.decodeOptionalObjectInput(
        map['workerConfig'],
        ClusterClusterConfigWorkerConfig.fromMap,
      ),
      workerFlexibleConfig: pulumi.decodeOptionalObjectInput(
        map['workerFlexibleConfig'],
        ClusterClusterConfigWorkerFlexibleConfig.fromMap,
      ),
    );
  }
}
