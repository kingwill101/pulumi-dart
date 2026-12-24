// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_template_placement_managed_cluster_config_autoscaling_config.dart';
import 'workflow_template_placement_managed_cluster_config_encryption_config.dart';
import 'workflow_template_placement_managed_cluster_config_endpoint_config.dart';
import 'workflow_template_placement_managed_cluster_config_gce_cluster_config.dart';
import 'workflow_template_placement_managed_cluster_config_gke_cluster_config.dart';
import 'workflow_template_placement_managed_cluster_config_initialization_action.dart';
import 'workflow_template_placement_managed_cluster_config_lifecycle_config.dart';
import 'workflow_template_placement_managed_cluster_config_master_config.dart';
import 'workflow_template_placement_managed_cluster_config_master_flexible_config.dart';
import 'workflow_template_placement_managed_cluster_config_metastore_config.dart';
import 'workflow_template_placement_managed_cluster_config_secondary_worker_config.dart';
import 'workflow_template_placement_managed_cluster_config_secondary_worker_flexible_config.dart';
import 'workflow_template_placement_managed_cluster_config_security_config.dart';
import 'workflow_template_placement_managed_cluster_config_software_config.dart';
import 'workflow_template_placement_managed_cluster_config_worker_config.dart';
import 'workflow_template_placement_managed_cluster_config_worker_flexible_config.dart';

class const WorkflowTemplatePlacementManagedClusterConfig({
  /// Autoscaling config for the policy associated with the cluster. Cluster does not autoscale if this field is unset.
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigAutoscalingConfig?
  >?
  autoscalingConfig,

  /// Encryption settings for the cluster.
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigEncryptionConfig?
  >?
  encryptionConfig,

  /// Port/endpoint configuration for this cluster
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigEndpointConfig?
  >?
  endpointConfig,

  /// The shared Compute Engine config settings for all instances in a cluster. Structure is documented below.
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigGceClusterConfig?
  >?
  gceClusterConfig,

  /// The Kubernetes Engine config for Dataproc clusters deployed to Kubernetes. Setting this is considered mutually exclusive with Compute Engine-based options such as `gceClusterConfig`, `masterConfig`, `workerConfig`, `secondaryWorkerConfig`, and `autoscalingConfig`.
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigGkeClusterConfig?
  >?
  gkeClusterConfig,

  /// Commands to execute on each node after config is completed. By default, executables are run on master and all worker nodes. You can test a node's `role` metadata to run an executable on a master or worker node, as shown below using `curl` (you can also use `wget`): ROLE=$(curl -H Metadata-Flavor:Google http://metadata/computeMetadata/v1/instance/attributes/dataproc-role) if ; then ... master specific actions ... else ... worker specific actions ... fi
  final pulumi.Input<
    List<WorkflowTemplatePlacementManagedClusterConfigInitializationAction>?
  >?
  initializationActions,

  /// Lifecycle setting for the cluster.
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigLifecycleConfig?
  >?
  lifecycleConfig,

  /// The Compute Engine config settings for additional worker instances in a cluster. Structure is documented below.
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigMasterConfig?
  >?
  masterConfig,

  /// The Compute Engine flexible config settings for the master instance in a cluster. Structure is documented below.
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigMasterFlexibleConfig?
  >?
  masterFlexibleConfig,

  /// Metastore configuration.
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigMetastoreConfig?
  >?
  metastoreConfig,

  /// The Compute Engine config settings for additional worker instances in a cluster. Structure is documented below.
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfig?
  >?
  secondaryWorkerConfig,

  /// The Compute Engine flexible config settings for additional worker instances in a cluster. Structure is documented below.
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerFlexibleConfig?
  >?
  secondaryWorkerFlexibleConfig,

  /// Security settings for the cluster.
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigSecurityConfig?
  >?
  securityConfig,

  /// The config settings for software inside the cluster.
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigSoftwareConfig?
  >?
  softwareConfig,

  /// A Cloud Storage bucket used to stage job dependencies, config files, and job driver console output. If you do not specify a staging bucket, Cloud Dataproc will determine a Cloud Storage location (US, ASIA, or EU) for your cluster's staging bucket according to the Compute Engine zone where your cluster is deployed, and then create and manage this project-level, per-location bucket (see [Dataproc staging and temp buckets](https://docs.cloud.google.com/dataproc/docs/concepts/configuring-clusters/staging-bucket)).
  final pulumi.Input<String?>? stagingBucket,

  /// A Cloud Storage bucket used to store ephemeral cluster and jobs data, such as Spark and MapReduce history files. If you do not specify a temp bucket, Dataproc will determine a Cloud Storage location (US, ASIA, or EU) for your cluster's temp bucket according to the Compute Engine zone where your cluster is deployed, and then create and manage this project-level, per-location bucket. The default bucket has a TTL of 90 days, but you can use any TTL (or none) if you specify a bucket.
  final pulumi.Input<String?>? tempBucket,

  /// The Compute Engine config settings for additional worker instances in a cluster. Structure is documented below.
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigWorkerConfig?
  >?
  workerConfig,

  /// The Compute Engine flexible config settings for worker instances in a cluster. Structure is documented below.
  ///
  /// - - -
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigWorkerFlexibleConfig?
  >?
  workerFlexibleConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigAutoscalingConfig,
            Map<String, dynamic>
          >(autoscalingConfig, (value) => value.toMap()),
      'encryptionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigEncryptionConfig,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'endpointConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigEndpointConfig,
            Map<String, dynamic>
          >(endpointConfig, (value) => value.toMap()),
      'gceClusterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigGceClusterConfig,
            Map<String, dynamic>
          >(gceClusterConfig, (value) => value.toMap()),
      'gkeClusterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigGkeClusterConfig,
            Map<String, dynamic>
          >(gkeClusterConfig, (value) => value.toMap()),
      'initializationActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WorkflowTemplatePlacementManagedClusterConfigInitializationAction
            >,
            List<Map<String, dynamic>>
          >(
            initializationActions,
            (value) =>
                pulumi.Input.encodeList<
                  WorkflowTemplatePlacementManagedClusterConfigInitializationAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lifecycleConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigLifecycleConfig,
            Map<String, dynamic>
          >(lifecycleConfig, (value) => value.toMap()),
      'masterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigMasterConfig,
            Map<String, dynamic>
          >(masterConfig, (value) => value.toMap()),
      'masterFlexibleConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigMasterFlexibleConfig,
            Map<String, dynamic>
          >(masterFlexibleConfig, (value) => value.toMap()),
      'metastoreConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigMetastoreConfig,
            Map<String, dynamic>
          >(metastoreConfig, (value) => value.toMap()),
      'secondaryWorkerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfig,
            Map<String, dynamic>
          >(secondaryWorkerConfig, (value) => value.toMap()),
      'secondaryWorkerFlexibleConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerFlexibleConfig,
            Map<String, dynamic>
          >(secondaryWorkerFlexibleConfig, (value) => value.toMap()),
      'securityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigSecurityConfig,
            Map<String, dynamic>
          >(securityConfig, (value) => value.toMap()),
      'softwareConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigSoftwareConfig,
            Map<String, dynamic>
          >(softwareConfig, (value) => value.toMap()),
      'stagingBucket': ?stagingBucket,
      'tempBucket': ?tempBucket,
      'workerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigWorkerConfig,
            Map<String, dynamic>
          >(workerConfig, (value) => value.toMap()),
      'workerFlexibleConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigWorkerFlexibleConfig,
            Map<String, dynamic>
          >(workerFlexibleConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingConfig: pulumi.decodeOptionalObjectInput(
        map['autoscalingConfig'],
        WorkflowTemplatePlacementManagedClusterConfigAutoscalingConfig.fromMap,
      ),
      encryptionConfig: pulumi.decodeOptionalObjectInput(
        map['encryptionConfig'],
        WorkflowTemplatePlacementManagedClusterConfigEncryptionConfig.fromMap,
      ),
      endpointConfig: pulumi.decodeOptionalObjectInput(
        map['endpointConfig'],
        WorkflowTemplatePlacementManagedClusterConfigEndpointConfig.fromMap,
      ),
      gceClusterConfig: pulumi.decodeOptionalObjectInput(
        map['gceClusterConfig'],
        WorkflowTemplatePlacementManagedClusterConfigGceClusterConfig.fromMap,
      ),
      gkeClusterConfig: pulumi.decodeOptionalObjectInput(
        map['gkeClusterConfig'],
        WorkflowTemplatePlacementManagedClusterConfigGkeClusterConfig.fromMap,
      ),
      initializationActions: pulumi.decodeOptionalInput(
        map['initializationActions'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkflowTemplatePlacementManagedClusterConfigInitializationAction
              .fromMap,
        ),
      ),
      lifecycleConfig: pulumi.decodeOptionalObjectInput(
        map['lifecycleConfig'],
        WorkflowTemplatePlacementManagedClusterConfigLifecycleConfig.fromMap,
      ),
      masterConfig: pulumi.decodeOptionalObjectInput(
        map['masterConfig'],
        WorkflowTemplatePlacementManagedClusterConfigMasterConfig.fromMap,
      ),
      masterFlexibleConfig: pulumi.decodeOptionalObjectInput(
        map['masterFlexibleConfig'],
        WorkflowTemplatePlacementManagedClusterConfigMasterFlexibleConfig
            .fromMap,
      ),
      metastoreConfig: pulumi.decodeOptionalObjectInput(
        map['metastoreConfig'],
        WorkflowTemplatePlacementManagedClusterConfigMetastoreConfig.fromMap,
      ),
      secondaryWorkerConfig: pulumi.decodeOptionalObjectInput(
        map['secondaryWorkerConfig'],
        WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfig
            .fromMap,
      ),
      secondaryWorkerFlexibleConfig: pulumi.decodeOptionalObjectInput(
        map['secondaryWorkerFlexibleConfig'],
        WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerFlexibleConfig
            .fromMap,
      ),
      securityConfig: pulumi.decodeOptionalObjectInput(
        map['securityConfig'],
        WorkflowTemplatePlacementManagedClusterConfigSecurityConfig.fromMap,
      ),
      softwareConfig: pulumi.decodeOptionalObjectInput(
        map['softwareConfig'],
        WorkflowTemplatePlacementManagedClusterConfigSoftwareConfig.fromMap,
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
        WorkflowTemplatePlacementManagedClusterConfigWorkerConfig.fromMap,
      ),
      workerFlexibleConfig: pulumi.decodeOptionalObjectInput(
        map['workerFlexibleConfig'],
        WorkflowTemplatePlacementManagedClusterConfigWorkerFlexibleConfig
            .fromMap,
      ),
    );
  }
}
