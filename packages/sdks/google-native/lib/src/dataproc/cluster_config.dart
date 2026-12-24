// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscaling_config.dart';
import 'auxiliary_node_group.dart';
import 'dataproc_metric_config.dart';
import 'encryption_config.dart';
import 'endpoint_config.dart';
import 'gce_cluster_config.dart';
import 'gke_cluster_config.dart';
import 'instance_group_config.dart';
import 'lifecycle_config.dart';
import 'metastore_config.dart';
import 'node_initialization_action.dart';
import 'security_config.dart';
import 'software_config.dart';

/// The cluster config.
class const ClusterConfig({
  /// Optional. Autoscaling config for the policy associated with the cluster. Cluster does not autoscale if this field is unset.
  final pulumi.Input<AutoscalingConfig?>? autoscalingConfig,

  /// Optional. The node group settings.
  final pulumi.Input<List<AuxiliaryNodeGroup>?>? auxiliaryNodeGroups,

  /// Optional. A Cloud Storage bucket used to stage job dependencies, config files, and job driver console output. If you do not specify a staging bucket, Cloud Dataproc will determine a Cloud Storage location (US, ASIA, or EU) for your cluster's staging bucket according to the Compute Engine zone where your cluster is deployed, and then create and manage this project-level, per-location bucket (see Dataproc staging and temp buckets (https://cloud.google.com/dataproc/docs/concepts/configuring-clusters/staging-bucket)). This field requires a Cloud Storage bucket name, not a gs://... URI to a Cloud Storage bucket.
  final pulumi.Input<String?>? configBucket,

  /// Optional. The config for Dataproc metrics.
  final pulumi.Input<DataprocMetricConfig?>? dataprocMetricConfig,

  /// Optional. Encryption settings for the cluster.
  final pulumi.Input<EncryptionConfig?>? encryptionConfig,

  /// Optional. Port/endpoint configuration for this cluster
  final pulumi.Input<EndpointConfig?>? endpointConfig,

  /// Optional. The shared Compute Engine config settings for all instances in a cluster.
  final pulumi.Input<GceClusterConfig?>? gceClusterConfig,

  /// Optional. BETA. The Kubernetes Engine config for Dataproc clusters deployed to The Kubernetes Engine config for Dataproc clusters deployed to Kubernetes. These config settings are mutually exclusive with Compute Engine-based options, such as gce_cluster_config, master_config, worker_config, secondary_worker_config, and autoscaling_config.
  final pulumi.Input<GkeClusterConfig?>? gkeClusterConfig,

  /// Optional. Commands to execute on each node after config is completed. By default, executables are run on master and all worker nodes. You can test a node's role metadata to run an executable on a master or worker node, as shown below using curl (you can also use wget): ROLE=$(curl -H Metadata-Flavor:Google http://metadata/computeMetadata/v1/instance/attributes/dataproc-role) if [[ "${ROLE}" == 'Master' ]]; then ... master specific actions ... else ... worker specific actions ... fi
  final pulumi.Input<List<NodeInitializationAction>?>? initializationActions,

  /// Optional. Lifecycle setting for the cluster.
  final pulumi.Input<LifecycleConfig?>? lifecycleConfig,

  /// Optional. The Compute Engine config settings for the cluster's master instance.
  final pulumi.Input<InstanceGroupConfig?>? masterConfig,

  /// Optional. Metastore configuration.
  final pulumi.Input<MetastoreConfig?>? metastoreConfig,

  /// Optional. The Compute Engine config settings for a cluster's secondary worker instances
  final pulumi.Input<InstanceGroupConfig?>? secondaryWorkerConfig,

  /// Optional. Security settings for the cluster.
  final pulumi.Input<SecurityConfig?>? securityConfig,

  /// Optional. The config settings for cluster software.
  final pulumi.Input<SoftwareConfig?>? softwareConfig,

  /// Optional. A Cloud Storage bucket used to store ephemeral cluster and jobs data, such as Spark and MapReduce history files. If you do not specify a temp bucket, Dataproc will determine a Cloud Storage location (US, ASIA, or EU) for your cluster's temp bucket according to the Compute Engine zone where your cluster is deployed, and then create and manage this project-level, per-location bucket. The default bucket has a TTL of 90 days, but you can use any TTL (or none) if you specify a bucket (see Dataproc staging and temp buckets (https://cloud.google.com/dataproc/docs/concepts/configuring-clusters/staging-bucket)). This field requires a Cloud Storage bucket name, not a gs://... URI to a Cloud Storage bucket.
  final pulumi.Input<String?>? tempBucket,

  /// Optional. The Compute Engine config settings for the cluster's worker instances.
  final pulumi.Input<InstanceGroupConfig?>? workerConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AutoscalingConfig,
            Map<String, dynamic>
          >(autoscalingConfig, (value) => value.toMap()),
      'auxiliaryNodeGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuxiliaryNodeGroup>,
            List<Map<String, dynamic>>
          >(
            auxiliaryNodeGroups,
            (value) =>
                pulumi.Input.encodeList<
                  AuxiliaryNodeGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configBucket': ?configBucket,
      'dataprocMetricConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataprocMetricConfig,
            Map<String, dynamic>
          >(dataprocMetricConfig, (value) => value.toMap()),
      'encryptionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionConfig,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'endpointConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointConfig,
            Map<String, dynamic>
          >(endpointConfig, (value) => value.toMap()),
      'gceClusterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GceClusterConfig,
            Map<String, dynamic>
          >(gceClusterConfig, (value) => value.toMap()),
      'gkeClusterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GkeClusterConfig,
            Map<String, dynamic>
          >(gkeClusterConfig, (value) => value.toMap()),
      'initializationActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodeInitializationAction>,
            List<Map<String, dynamic>>
          >(
            initializationActions,
            (value) =>
                pulumi.Input.encodeList<
                  NodeInitializationAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lifecycleConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LifecycleConfig,
            Map<String, dynamic>
          >(lifecycleConfig, (value) => value.toMap()),
      'masterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceGroupConfig,
            Map<String, dynamic>
          >(masterConfig, (value) => value.toMap()),
      'metastoreConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MetastoreConfig,
            Map<String, dynamic>
          >(metastoreConfig, (value) => value.toMap()),
      'secondaryWorkerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceGroupConfig,
            Map<String, dynamic>
          >(secondaryWorkerConfig, (value) => value.toMap()),
      'securityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityConfig,
            Map<String, dynamic>
          >(securityConfig, (value) => value.toMap()),
      'softwareConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SoftwareConfig,
            Map<String, dynamic>
          >(softwareConfig, (value) => value.toMap()),
      'tempBucket': ?tempBucket,
      'workerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceGroupConfig,
            Map<String, dynamic>
          >(workerConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingConfig: pulumi.decodeOptionalObjectInput(
        map['autoscalingConfig'],
        AutoscalingConfig.fromMap,
      ),
      auxiliaryNodeGroups: pulumi.decodeOptionalInput(
        map['auxiliaryNodeGroups'],
        (value) => pulumi.decodeObjectList(value, AuxiliaryNodeGroup.fromMap),
      ),
      configBucket: pulumi.decodeOptionalInput(
        map['configBucket'],
        pulumi.decodeString,
      ),
      dataprocMetricConfig: pulumi.decodeOptionalObjectInput(
        map['dataprocMetricConfig'],
        DataprocMetricConfig.fromMap,
      ),
      encryptionConfig: pulumi.decodeOptionalObjectInput(
        map['encryptionConfig'],
        EncryptionConfig.fromMap,
      ),
      endpointConfig: pulumi.decodeOptionalObjectInput(
        map['endpointConfig'],
        EndpointConfig.fromMap,
      ),
      gceClusterConfig: pulumi.decodeOptionalObjectInput(
        map['gceClusterConfig'],
        GceClusterConfig.fromMap,
      ),
      gkeClusterConfig: pulumi.decodeOptionalObjectInput(
        map['gkeClusterConfig'],
        GkeClusterConfig.fromMap,
      ),
      initializationActions: pulumi.decodeOptionalInput(
        map['initializationActions'],
        (value) =>
            pulumi.decodeObjectList(value, NodeInitializationAction.fromMap),
      ),
      lifecycleConfig: pulumi.decodeOptionalObjectInput(
        map['lifecycleConfig'],
        LifecycleConfig.fromMap,
      ),
      masterConfig: pulumi.decodeOptionalObjectInput(
        map['masterConfig'],
        InstanceGroupConfig.fromMap,
      ),
      metastoreConfig: pulumi.decodeOptionalObjectInput(
        map['metastoreConfig'],
        MetastoreConfig.fromMap,
      ),
      secondaryWorkerConfig: pulumi.decodeOptionalObjectInput(
        map['secondaryWorkerConfig'],
        InstanceGroupConfig.fromMap,
      ),
      securityConfig: pulumi.decodeOptionalObjectInput(
        map['securityConfig'],
        SecurityConfig.fromMap,
      ),
      softwareConfig: pulumi.decodeOptionalObjectInput(
        map['softwareConfig'],
        SoftwareConfig.fromMap,
      ),
      tempBucket: pulumi.decodeOptionalInput(
        map['tempBucket'],
        pulumi.decodeString,
      ),
      workerConfig: pulumi.decodeOptionalObjectInput(
        map['workerConfig'],
        InstanceGroupConfig.fromMap,
      ),
    );
  }
}
