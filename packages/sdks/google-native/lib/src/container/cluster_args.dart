// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'addons_config.dart';
import 'authenticator_groups_config.dart';
import 'autopilot.dart';
import 'binary_authorization.dart';
import 'cluster_autoscaling.dart';
import 'confidential_nodes.dart';
import 'cost_management_config.dart';
import 'database_encryption.dart';
import 'fleet.dart';
import 'identity_service_config.dart';
import 'ipallocation_policy.dart';
import 'k8s_beta_apiconfig.dart';
import 'legacy_abac.dart';
import 'logging_config.dart';
import 'maintenance_policy.dart';
import 'master_auth.dart';
import 'master_authorized_networks_config.dart';
import 'max_pods_constraint.dart';
import 'mesh_certificates.dart';
import 'monitoring_config.dart';
import 'network_config.dart';
import 'network_policy.dart';
import 'node_config.dart';
import 'node_pool.dart';
import 'node_pool_auto_config.dart';
import 'node_pool_defaults.dart';
import 'notification_config.dart';
import 'parent_product_config.dart';
import 'private_cluster_config.dart';
import 'release_channel.dart';
import 'resource_usage_export_config.dart';
import 'security_posture_config.dart';
import 'shielded_nodes.dart';
import 'status_condition.dart';
import 'vertical_pod_autoscaling.dart';
import 'workload_identity_config.dart';

/// {@template pulumi_container_v1_cluster_args_doc}
/// The set of arguments for Cluster.
/// {@endtemplate}
/// {@macro pulumi_container_v1_cluster_args_doc}
class const ClusterArgs({
  /// Configurations for the various addons available to run in the cluster.
  final pulumi.Input<AddonsConfig?>? addonsConfig,

  /// Configuration controlling RBAC group membership information.
  final pulumi.Input<AuthenticatorGroupsConfig?>? authenticatorGroupsConfig,

  /// Autopilot configuration for the cluster.
  final pulumi.Input<Autopilot?>? autopilot,

  /// Cluster-level autoscaling configuration.
  final pulumi.Input<ClusterAutoscaling?>? autoscaling,

  /// Configuration for Binary Authorization.
  final pulumi.Input<BinaryAuthorization?>? binaryAuthorization,

  /// The IP address range of the container pods in this cluster, in [CIDR](http://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing) notation (e.g. `10.96.0.0/14`). Leave blank to have one automatically chosen or specify a `/14` block in `10.0.0.0/8`.
  final pulumi.Input<String?>? clusterIpv4Cidr,

  /// Which conditions caused the current cluster state.
  final pulumi.Input<List<StatusCondition>?>? conditions,

  /// Configuration of Confidential Nodes. All the nodes in the cluster will be Confidential VM once enabled.
  final pulumi.Input<ConfidentialNodes?>? confidentialNodes,

  /// Configuration for the fine-grained cost management feature.
  final pulumi.Input<CostManagementConfig?>? costManagementConfig,

  /// Configuration of etcd encryption.
  final pulumi.Input<DatabaseEncryption?>? databaseEncryption,

  /// The default constraint on the maximum number of pods that can be run simultaneously on a node in the node pool of this cluster. Only honored if cluster created with IP Alias support.
  final pulumi.Input<MaxPodsConstraint?>? defaultMaxPodsConstraint,

  /// An optional description of this cluster.
  final pulumi.Input<String?>? description,

  /// Beta APIs Config
  final pulumi.Input<K8sBetaAPIConfig?>? enableK8sBetaApis,

  /// Kubernetes alpha features are enabled on this cluster. This includes alpha API groups (e.g. v1alpha1) and features that may not be production ready in the kubernetes version of the master and nodes. The cluster has no SLA for uptime and master/node upgrades are disabled. Alpha enabled clusters are automatically deleted thirty days after creation.
  final pulumi.Input<bool?>? enableKubernetesAlpha,

  /// Enable the ability to use Cloud TPUs in this cluster.
  final pulumi.Input<bool?>? enableTpu,

  /// GKE Enterprise Configuration.
  final pulumi.Input<Map<String, dynamic>?>? enterpriseConfig,

  /// This checksum is computed by the server based on the value of cluster fields, and may be sent on update requests to ensure the client has an up-to-date value before proceeding.
  final pulumi.Input<String?>? etag,

  /// Fleet information for the cluster.
  final pulumi.Input<Fleet?>? fleet,

  /// Configuration for Identity Service component.
  final pulumi.Input<IdentityServiceConfig?>? identityServiceConfig,

  /// The initial Kubernetes version for this cluster. Valid versions are those found in validMasterVersions returned by getServerConfig. The version can be upgraded over time; such upgrades are reflected in currentMasterVersion and currentNodeVersion. Users may specify either explicit versions offered by Kubernetes Engine or version aliases, which have the following behavior: - "latest": picks the highest valid Kubernetes version - "1.X": picks the highest valid patch+gke.N patch in the 1.X version - "1.X.Y": picks the highest valid gke.N patch in the 1.X.Y version - "1.X.Y-gke.N": picks an explicit Kubernetes version - "","-": picks the default Kubernetes version
  final pulumi.Input<String?>? initialClusterVersion,

  /// The number of nodes to create in this cluster. You must ensure that your Compute Engine [resource quota](https://cloud.google.com/compute/quotas) is sufficient for this number of instances. You must also have available firewall and routes quota. For requests, this field should only be used in lieu of a "node_pool" object, since this configuration (along with the "node_config") will be used to create a "NodePool" object with an auto-generated name. Do not use this and a node_pool at the same time. This field is deprecated, use node_pool.initial_node_count instead.
  final pulumi.Input<int?>? initialNodeCount,

  /// Deprecated. Use node_pools.instance_group_urls.
  final pulumi.Input<List<String>?>? instanceGroupUrls,

  /// Configuration for cluster IP allocation.
  final pulumi.Input<IPAllocationPolicy?>? ipAllocationPolicy,

  /// Configuration for the legacy ABAC authorization mode.
  final pulumi.Input<LegacyAbac?>? legacyAbac,
  final pulumi.Input<String?>? location,

  /// The list of Google Compute Engine [zones](https://cloud.google.com/compute/docs/zones#available) in which the cluster's nodes should be located. This field provides a default value if [NodePool.Locations](https://cloud.google.com/kubernetes-engine/docs/reference/rest/v1/projects.locations.clusters.nodePools#NodePool.FIELDS.locations) are not specified during node pool creation. Warning: changing cluster locations will update the [NodePool.Locations](https://cloud.google.com/kubernetes-engine/docs/reference/rest/v1/projects.locations.clusters.nodePools#NodePool.FIELDS.locations) of all node pools and will result in nodes being added and/or removed.
  final pulumi.Input<List<String>?>? locations,

  /// Logging configuration for the cluster.
  final pulumi.Input<LoggingConfig?>? loggingConfig,

  /// The logging service the cluster should use to write logs. Currently available options: * `logging.googleapis.com/kubernetes` - The Cloud Logging service with a Kubernetes-native resource model * `logging.googleapis.com` - The legacy Cloud Logging service (no longer available as of GKE 1.15). * `none` - no logs will be exported from the cluster. If left as an empty string,`logging.googleapis.com/kubernetes` will be used for GKE 1.14+ or `logging.googleapis.com` for earlier versions.
  final pulumi.Input<String?>? loggingService,

  /// Configure the maintenance policy for this cluster.
  final pulumi.Input<MaintenancePolicy?>? maintenancePolicy,

  /// The authentication information for accessing the master endpoint. If unspecified, the defaults are used: For clusters before v1.12, if master_auth is unspecified, `username` will be set to "admin", a random password will be generated, and a client certificate will be issued.
  final pulumi.Input<MasterAuth?>? masterAuth,

  /// The configuration options for master authorized networks feature.
  final pulumi.Input<MasterAuthorizedNetworksConfig?>?
  masterAuthorizedNetworksConfig,

  /// Configuration for issuance of mTLS keys and certificates to Kubernetes pods.
  final pulumi.Input<MeshCertificates?>? meshCertificates,

  /// Monitoring configuration for the cluster.
  final pulumi.Input<MonitoringConfig?>? monitoringConfig,

  /// The monitoring service the cluster should use to write metrics. Currently available options: * "monitoring.googleapis.com/kubernetes" - The Cloud Monitoring service with a Kubernetes-native resource model * `monitoring.googleapis.com` - The legacy Cloud Monitoring service (no longer available as of GKE 1.15). * `none` - No metrics will be exported from the cluster. If left as an empty string,`monitoring.googleapis.com/kubernetes` will be used for GKE 1.14+ or `monitoring.googleapis.com` for earlier versions.
  final pulumi.Input<String?>? monitoringService,

  /// The name of this cluster. The name must be unique within this project and location (e.g. zone or region), and can be up to 40 characters with the following restrictions: * Lowercase letters, numbers, and hyphens only. * Must start with a letter. * Must end with a number or a letter.
  final pulumi.Input<String?>? name,

  /// The name of the Google Compute Engine [network](https://cloud.google.com/compute/docs/networks-and-firewalls#networks) to which the cluster is connected. If left unspecified, the `default` network will be used.
  final pulumi.Input<String?>? network,

  /// Configuration for cluster networking.
  final pulumi.Input<NetworkConfig?>? networkConfig,

  /// Configuration options for the NetworkPolicy feature.
  final pulumi.Input<NetworkPolicy?>? networkPolicy,

  /// Parameters used in creating the cluster's nodes. For requests, this field should only be used in lieu of a "node_pool" object, since this configuration (along with the "initial_node_count") will be used to create a "NodePool" object with an auto-generated name. Do not use this and a node_pool at the same time. For responses, this field will be populated with the node configuration of the first node pool. (For configuration of each node pool, see `node_pool.config`) If unspecified, the defaults are used. This field is deprecated, use node_pool.config instead.
  final pulumi.Input<NodeConfig?>? nodeConfig,

  /// Node pool configs that apply to all auto-provisioned node pools in autopilot clusters and node auto-provisioning enabled clusters.
  final pulumi.Input<NodePoolAutoConfig?>? nodePoolAutoConfig,

  /// Default NodePool settings for the entire cluster. These settings are overridden if specified on the specific NodePool object.
  final pulumi.Input<NodePoolDefaults?>? nodePoolDefaults,

  /// The node pools associated with this cluster. This field should not be set if "node_config" or "initial_node_count" are specified.
  final pulumi.Input<List<NodePool>?>? nodePools,

  /// Notification configuration of the cluster.
  final pulumi.Input<NotificationConfig?>? notificationConfig,

  /// The parent (project and location) where the cluster will be created. Specified in the format `projects/*/locations/*`.
  final pulumi.Input<String?>? parent,

  /// The configuration of the parent product of the cluster. This field is used by Google internal products that are built on top of the GKE cluster and take the ownership of the cluster.
  final pulumi.Input<ParentProductConfig?>? parentProductConfig,

  /// Configuration for private cluster.
  final pulumi.Input<PrivateClusterConfig?>? privateClusterConfig,

  /// Deprecated. The Google Developers Console [project ID or project number](https://cloud.google.com/resource-manager/docs/creating-managing-projects). This field has been deprecated and replaced by the parent field.
  final pulumi.Input<String?>? project,

  /// Release channel configuration. If left unspecified on cluster creation and a version is specified, the cluster is enrolled in the most mature release channel where the version is available (first checking STABLE, then REGULAR, and finally RAPID). Otherwise, if no release channel configuration and no version is specified, the cluster is enrolled in the REGULAR channel with its default version.
  final pulumi.Input<ReleaseChannel?>? releaseChannel,

  /// The resource labels for the cluster to use to annotate any related Google Compute Engine resources.
  final pulumi.Input<Map<String, String>?>? resourceLabels,

  /// Configuration for exporting resource usages. Resource usage export is disabled when this config is unspecified.
  final pulumi.Input<ResourceUsageExportConfig?>? resourceUsageExportConfig,

  /// Enable/Disable Security Posture API features for the cluster.
  final pulumi.Input<SecurityPostureConfig?>? securityPostureConfig,

  /// Shielded Nodes configuration.
  final pulumi.Input<ShieldedNodes?>? shieldedNodes,

  /// The name of the Google Compute Engine [subnetwork](https://cloud.google.com/compute/docs/subnetworks) to which the cluster is connected.
  final pulumi.Input<String?>? subnetwork,

  /// Cluster-level Vertical Pod Autoscaling configuration.
  final pulumi.Input<VerticalPodAutoscaling?>? verticalPodAutoscaling,

  /// Configuration for the use of Kubernetes Service Accounts in GCP IAM policies.
  final pulumi.Input<WorkloadIdentityConfig?>? workloadIdentityConfig,

  /// Deprecated. The name of the Google Compute Engine [zone](https://cloud.google.com/compute/docs/zones#available) in which the cluster resides. This field has been deprecated and replaced by the parent field.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AddonsConfig,
            Map<String, dynamic>
          >(addonsConfig, (value) => value.toMap()),
      'authenticatorGroupsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AuthenticatorGroupsConfig,
            Map<String, dynamic>
          >(authenticatorGroupsConfig, (value) => value.toMap()),
      'autopilot':
          ?pulumi.Input.mapOptionalInputValue<Autopilot, Map<String, dynamic>>(
            autopilot,
            (value) => value.toMap(),
          ),
      'autoscaling':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterAutoscaling,
            Map<String, dynamic>
          >(autoscaling, (value) => value.toMap()),
      'binaryAuthorization':
          ?pulumi.Input.mapOptionalInputValue<
            BinaryAuthorization,
            Map<String, dynamic>
          >(binaryAuthorization, (value) => value.toMap()),
      'clusterIpv4Cidr': ?clusterIpv4Cidr,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<StatusCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<StatusCondition, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'confidentialNodes':
          ?pulumi.Input.mapOptionalInputValue<
            ConfidentialNodes,
            Map<String, dynamic>
          >(confidentialNodes, (value) => value.toMap()),
      'costManagementConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CostManagementConfig,
            Map<String, dynamic>
          >(costManagementConfig, (value) => value.toMap()),
      'databaseEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseEncryption,
            Map<String, dynamic>
          >(databaseEncryption, (value) => value.toMap()),
      'defaultMaxPodsConstraint':
          ?pulumi.Input.mapOptionalInputValue<
            MaxPodsConstraint,
            Map<String, dynamic>
          >(defaultMaxPodsConstraint, (value) => value.toMap()),
      'description': ?description,
      'enableK8sBetaApis':
          ?pulumi.Input.mapOptionalInputValue<
            K8sBetaAPIConfig,
            Map<String, dynamic>
          >(enableK8sBetaApis, (value) => value.toMap()),
      'enableKubernetesAlpha': ?enableKubernetesAlpha,
      'enableTpu': ?enableTpu,
      'enterpriseConfig': ?enterpriseConfig,
      'etag': ?etag,
      'fleet': ?pulumi.Input.mapOptionalInputValue<Fleet, Map<String, dynamic>>(
        fleet,
        (value) => value.toMap(),
      ),
      'identityServiceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityServiceConfig,
            Map<String, dynamic>
          >(identityServiceConfig, (value) => value.toMap()),
      'initialClusterVersion': ?initialClusterVersion,
      'initialNodeCount': ?initialNodeCount,
      'instanceGroupUrls': ?instanceGroupUrls,
      'ipAllocationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            IPAllocationPolicy,
            Map<String, dynamic>
          >(ipAllocationPolicy, (value) => value.toMap()),
      'legacyAbac':
          ?pulumi.Input.mapOptionalInputValue<LegacyAbac, Map<String, dynamic>>(
            legacyAbac,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'locations': ?locations,
      'loggingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LoggingConfig,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
      'loggingService': ?loggingService,
      'maintenancePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            MaintenancePolicy,
            Map<String, dynamic>
          >(maintenancePolicy, (value) => value.toMap()),
      'masterAuth':
          ?pulumi.Input.mapOptionalInputValue<MasterAuth, Map<String, dynamic>>(
            masterAuth,
            (value) => value.toMap(),
          ),
      'masterAuthorizedNetworksConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MasterAuthorizedNetworksConfig,
            Map<String, dynamic>
          >(masterAuthorizedNetworksConfig, (value) => value.toMap()),
      'meshCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            MeshCertificates,
            Map<String, dynamic>
          >(meshCertificates, (value) => value.toMap()),
      'monitoringConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringConfig,
            Map<String, dynamic>
          >(monitoringConfig, (value) => value.toMap()),
      'monitoringService': ?monitoringService,
      'name': ?name,
      'network': ?network,
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConfig,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'networkPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPolicy,
            Map<String, dynamic>
          >(networkPolicy, (value) => value.toMap()),
      'nodeConfig':
          ?pulumi.Input.mapOptionalInputValue<NodeConfig, Map<String, dynamic>>(
            nodeConfig,
            (value) => value.toMap(),
          ),
      'nodePoolAutoConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolAutoConfig,
            Map<String, dynamic>
          >(nodePoolAutoConfig, (value) => value.toMap()),
      'nodePoolDefaults':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolDefaults,
            Map<String, dynamic>
          >(nodePoolDefaults, (value) => value.toMap()),
      'nodePools':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodePool>,
            List<Map<String, dynamic>>
          >(
            nodePools,
            (value) => pulumi.Input.encodeList<NodePool, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'notificationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NotificationConfig,
            Map<String, dynamic>
          >(notificationConfig, (value) => value.toMap()),
      'parent': ?parent,
      'parentProductConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ParentProductConfig,
            Map<String, dynamic>
          >(parentProductConfig, (value) => value.toMap()),
      'privateClusterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateClusterConfig,
            Map<String, dynamic>
          >(privateClusterConfig, (value) => value.toMap()),
      'project': ?project,
      'releaseChannel':
          ?pulumi.Input.mapOptionalInputValue<
            ReleaseChannel,
            Map<String, dynamic>
          >(releaseChannel, (value) => value.toMap()),
      'resourceLabels': ?resourceLabels,
      'resourceUsageExportConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceUsageExportConfig,
            Map<String, dynamic>
          >(resourceUsageExportConfig, (value) => value.toMap()),
      'securityPostureConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPostureConfig,
            Map<String, dynamic>
          >(securityPostureConfig, (value) => value.toMap()),
      'shieldedNodes':
          ?pulumi.Input.mapOptionalInputValue<
            ShieldedNodes,
            Map<String, dynamic>
          >(shieldedNodes, (value) => value.toMap()),
      'subnetwork': ?subnetwork,
      'verticalPodAutoscaling':
          ?pulumi.Input.mapOptionalInputValue<
            VerticalPodAutoscaling,
            Map<String, dynamic>
          >(verticalPodAutoscaling, (value) => value.toMap()),
      'workloadIdentityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadIdentityConfig,
            Map<String, dynamic>
          >(workloadIdentityConfig, (value) => value.toMap()),
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonsConfig: pulumi.decodeOptionalObjectInput(
        map['addonsConfig'],
        AddonsConfig.fromMap,
      ),
      authenticatorGroupsConfig: pulumi.decodeOptionalObjectInput(
        map['authenticatorGroupsConfig'],
        AuthenticatorGroupsConfig.fromMap,
      ),
      autopilot: pulumi.decodeOptionalObjectInput(
        map['autopilot'],
        Autopilot.fromMap,
      ),
      autoscaling: pulumi.decodeOptionalObjectInput(
        map['autoscaling'],
        ClusterAutoscaling.fromMap,
      ),
      binaryAuthorization: pulumi.decodeOptionalObjectInput(
        map['binaryAuthorization'],
        BinaryAuthorization.fromMap,
      ),
      clusterIpv4Cidr: pulumi.decodeOptionalInput(
        map['clusterIpv4Cidr'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, StatusCondition.fromMap),
      ),
      confidentialNodes: pulumi.decodeOptionalObjectInput(
        map['confidentialNodes'],
        ConfidentialNodes.fromMap,
      ),
      costManagementConfig: pulumi.decodeOptionalObjectInput(
        map['costManagementConfig'],
        CostManagementConfig.fromMap,
      ),
      databaseEncryption: pulumi.decodeOptionalObjectInput(
        map['databaseEncryption'],
        DatabaseEncryption.fromMap,
      ),
      defaultMaxPodsConstraint: pulumi.decodeOptionalObjectInput(
        map['defaultMaxPodsConstraint'],
        MaxPodsConstraint.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enableK8sBetaApis: pulumi.decodeOptionalObjectInput(
        map['enableK8sBetaApis'],
        K8sBetaAPIConfig.fromMap,
      ),
      enableKubernetesAlpha: pulumi.decodeOptionalInput(
        map['enableKubernetesAlpha'],
        pulumi.decodeBool,
      ),
      enableTpu: pulumi.decodeOptionalInput(
        map['enableTpu'],
        pulumi.decodeBool,
      ),
      enterpriseConfig: pulumi.decodeOptionalInput(
        map['enterpriseConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      fleet: pulumi.decodeOptionalObjectInput(map['fleet'], Fleet.fromMap),
      identityServiceConfig: pulumi.decodeOptionalObjectInput(
        map['identityServiceConfig'],
        IdentityServiceConfig.fromMap,
      ),
      initialClusterVersion: pulumi.decodeOptionalInput(
        map['initialClusterVersion'],
        pulumi.decodeString,
      ),
      initialNodeCount: pulumi.decodeOptionalInput(
        map['initialNodeCount'],
        pulumi.decodeInt,
      ),
      instanceGroupUrls: pulumi.decodeOptionalInput(
        map['instanceGroupUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipAllocationPolicy: pulumi.decodeOptionalObjectInput(
        map['ipAllocationPolicy'],
        IPAllocationPolicy.fromMap,
      ),
      legacyAbac: pulumi.decodeOptionalObjectInput(
        map['legacyAbac'],
        LegacyAbac.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loggingConfig: pulumi.decodeOptionalObjectInput(
        map['loggingConfig'],
        LoggingConfig.fromMap,
      ),
      loggingService: pulumi.decodeOptionalInput(
        map['loggingService'],
        pulumi.decodeString,
      ),
      maintenancePolicy: pulumi.decodeOptionalObjectInput(
        map['maintenancePolicy'],
        MaintenancePolicy.fromMap,
      ),
      masterAuth: pulumi.decodeOptionalObjectInput(
        map['masterAuth'],
        MasterAuth.fromMap,
      ),
      masterAuthorizedNetworksConfig: pulumi.decodeOptionalObjectInput(
        map['masterAuthorizedNetworksConfig'],
        MasterAuthorizedNetworksConfig.fromMap,
      ),
      meshCertificates: pulumi.decodeOptionalObjectInput(
        map['meshCertificates'],
        MeshCertificates.fromMap,
      ),
      monitoringConfig: pulumi.decodeOptionalObjectInput(
        map['monitoringConfig'],
        MonitoringConfig.fromMap,
      ),
      monitoringService: pulumi.decodeOptionalInput(
        map['monitoringService'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        NetworkConfig.fromMap,
      ),
      networkPolicy: pulumi.decodeOptionalObjectInput(
        map['networkPolicy'],
        NetworkPolicy.fromMap,
      ),
      nodeConfig: pulumi.decodeOptionalObjectInput(
        map['nodeConfig'],
        NodeConfig.fromMap,
      ),
      nodePoolAutoConfig: pulumi.decodeOptionalObjectInput(
        map['nodePoolAutoConfig'],
        NodePoolAutoConfig.fromMap,
      ),
      nodePoolDefaults: pulumi.decodeOptionalObjectInput(
        map['nodePoolDefaults'],
        NodePoolDefaults.fromMap,
      ),
      nodePools: pulumi.decodeOptionalInput(
        map['nodePools'],
        (value) => pulumi.decodeObjectList(value, NodePool.fromMap),
      ),
      notificationConfig: pulumi.decodeOptionalObjectInput(
        map['notificationConfig'],
        NotificationConfig.fromMap,
      ),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      parentProductConfig: pulumi.decodeOptionalObjectInput(
        map['parentProductConfig'],
        ParentProductConfig.fromMap,
      ),
      privateClusterConfig: pulumi.decodeOptionalObjectInput(
        map['privateClusterConfig'],
        PrivateClusterConfig.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      releaseChannel: pulumi.decodeOptionalObjectInput(
        map['releaseChannel'],
        ReleaseChannel.fromMap,
      ),
      resourceLabels: pulumi.decodeOptionalInput(
        map['resourceLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceUsageExportConfig: pulumi.decodeOptionalObjectInput(
        map['resourceUsageExportConfig'],
        ResourceUsageExportConfig.fromMap,
      ),
      securityPostureConfig: pulumi.decodeOptionalObjectInput(
        map['securityPostureConfig'],
        SecurityPostureConfig.fromMap,
      ),
      shieldedNodes: pulumi.decodeOptionalObjectInput(
        map['shieldedNodes'],
        ShieldedNodes.fromMap,
      ),
      subnetwork: pulumi.decodeOptionalInput(
        map['subnetwork'],
        pulumi.decodeString,
      ),
      verticalPodAutoscaling: pulumi.decodeOptionalObjectInput(
        map['verticalPodAutoscaling'],
        VerticalPodAutoscaling.fromMap,
      ),
      workloadIdentityConfig: pulumi.decodeOptionalObjectInput(
        map['workloadIdentityConfig'],
        WorkloadIdentityConfig.fromMap,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
