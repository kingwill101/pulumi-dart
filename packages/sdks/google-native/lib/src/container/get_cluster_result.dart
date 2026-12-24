// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'addons_config_response.dart';
import 'authenticator_groups_config_response.dart';
import 'autopilot_response.dart';
import 'binary_authorization_response.dart';
import 'cluster_autoscaling_response.dart';
import 'confidential_nodes_response.dart';
import 'cost_management_config_response.dart';
import 'database_encryption_response.dart';
import 'enterprise_config_response.dart';
import 'fleet_response.dart';
import 'identity_service_config_response.dart';
import 'ipallocation_policy_response.dart';
import 'k8s_beta_apiconfig_response.dart';
import 'legacy_abac_response.dart';
import 'logging_config_response.dart';
import 'maintenance_policy_response.dart';
import 'master_auth_response.dart';
import 'master_authorized_networks_config_response.dart';
import 'max_pods_constraint_response.dart';
import 'mesh_certificates_response.dart';
import 'monitoring_config_response.dart';
import 'network_config_response.dart';
import 'network_policy_response.dart';
import 'node_config_response.dart';
import 'node_pool_auto_config_response.dart';
import 'node_pool_defaults_response.dart';
import 'node_pool_response.dart';
import 'notification_config_response.dart';
import 'parent_product_config_response.dart';
import 'private_cluster_config_response.dart';
import 'release_channel_response.dart';
import 'resource_usage_export_config_response.dart';
import 'security_posture_config_response.dart';
import 'shielded_nodes_response.dart';
import 'status_condition_response.dart';
import 'vertical_pod_autoscaling_response.dart';
import 'workload_identity_config_response.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  /// Configurations for the various addons available to run in the cluster.
  final AddonsConfigResponse? addonsConfig,

  /// Configuration controlling RBAC group membership information.
  final AuthenticatorGroupsConfigResponse? authenticatorGroupsConfig,

  /// Autopilot configuration for the cluster.
  final AutopilotResponse? autopilot,

  /// Cluster-level autoscaling configuration.
  final ClusterAutoscalingResponse? autoscaling,

  /// Configuration for Binary Authorization.
  final BinaryAuthorizationResponse? binaryAuthorization,

  /// The IP address range of the container pods in this cluster, in [CIDR](http://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing) notation (e.g. `10.96.0.0/14`). Leave blank to have one automatically chosen or specify a `/14` block in `10.0.0.0/8`.
  final String? clusterIpv4Cidr,

  /// Which conditions caused the current cluster state.
  final List<StatusConditionResponse>? conditions,

  /// Configuration of Confidential Nodes. All the nodes in the cluster will be Confidential VM once enabled.
  final ConfidentialNodesResponse? confidentialNodes,

  /// Configuration for the fine-grained cost management feature.
  final CostManagementConfigResponse? costManagementConfig,

  /// [Output only] The time the cluster was created, in [RFC3339](https://www.ietf.org/rfc/rfc3339.txt) text format.
  final String? createTime,

  /// [Output only] The current software version of the master endpoint.
  final String? currentMasterVersion,

  /// [Output only] The number of nodes currently in the cluster. Deprecated. Call Kubernetes API directly to retrieve node information.
  final int? currentNodeCount,

  /// [Output only] Deprecated, use [NodePools.version](https://cloud.google.com/kubernetes-engine/docs/reference/rest/v1/projects.locations.clusters.nodePools) instead. The current version of the node software components. If they are currently at multiple versions because they're in the process of being upgraded, this reflects the minimum version of all nodes.
  final String? currentNodeVersion,

  /// Configuration of etcd encryption.
  final DatabaseEncryptionResponse? databaseEncryption,

  /// The default constraint on the maximum number of pods that can be run simultaneously on a node in the node pool of this cluster. Only honored if cluster created with IP Alias support.
  final MaxPodsConstraintResponse? defaultMaxPodsConstraint,

  /// An optional description of this cluster.
  final String? description,

  /// Beta APIs Config
  final K8sBetaAPIConfigResponse? enableK8sBetaApis,

  /// Kubernetes alpha features are enabled on this cluster. This includes alpha API groups (e.g. v1alpha1) and features that may not be production ready in the kubernetes version of the master and nodes. The cluster has no SLA for uptime and master/node upgrades are disabled. Alpha enabled clusters are automatically deleted thirty days after creation.
  final bool? enableKubernetesAlpha,

  /// Enable the ability to use Cloud TPUs in this cluster.
  final bool? enableTpu,

  /// [Output only] The IP address of this cluster's master endpoint. The endpoint can be accessed from the internet at `https://username:password@endpoint/`. See the `masterAuth` property of this resource for username and password information.
  final String? endpoint,

  /// GKE Enterprise Configuration.
  final EnterpriseConfigResponse? enterpriseConfig,

  /// This checksum is computed by the server based on the value of cluster fields, and may be sent on update requests to ensure the client has an up-to-date value before proceeding.
  final String? etag,

  /// [Output only] The time the cluster will be automatically deleted in [RFC3339](https://www.ietf.org/rfc/rfc3339.txt) text format.
  final String? expireTime,

  /// Fleet information for the cluster.
  final FleetResponse? fleet,

  /// Configuration for Identity Service component.
  final IdentityServiceConfigResponse? identityServiceConfig,

  /// The initial Kubernetes version for this cluster. Valid versions are those found in validMasterVersions returned by getServerConfig. The version can be upgraded over time; such upgrades are reflected in currentMasterVersion and currentNodeVersion. Users may specify either explicit versions offered by Kubernetes Engine or version aliases, which have the following behavior: - "latest": picks the highest valid Kubernetes version - "1.X": picks the highest valid patch+gke.N patch in the 1.X version - "1.X.Y": picks the highest valid gke.N patch in the 1.X.Y version - "1.X.Y-gke.N": picks an explicit Kubernetes version - "","-": picks the default Kubernetes version
  final String? initialClusterVersion,

  /// The number of nodes to create in this cluster. You must ensure that your Compute Engine [resource quota](https://cloud.google.com/compute/quotas) is sufficient for this number of instances. You must also have available firewall and routes quota. For requests, this field should only be used in lieu of a "node_pool" object, since this configuration (along with the "node_config") will be used to create a "NodePool" object with an auto-generated name. Do not use this and a node_pool at the same time. This field is deprecated, use node_pool.initial_node_count instead.
  final int? initialNodeCount,

  /// Deprecated. Use node_pools.instance_group_urls.
  final List<String>? instanceGroupUrls,

  /// Configuration for cluster IP allocation.
  final IPAllocationPolicyResponse? ipAllocationPolicy,

  /// The fingerprint of the set of labels for this cluster.
  final String? labelFingerprint,

  /// Configuration for the legacy ABAC authorization mode.
  final LegacyAbacResponse? legacyAbac,

  /// [Output only] The name of the Google Compute Engine [zone](https://cloud.google.com/compute/docs/regions-zones/regions-zones#available) or [region](https://cloud.google.com/compute/docs/regions-zones/regions-zones#available) in which the cluster resides.
  final String? location,

  /// The list of Google Compute Engine [zones](https://cloud.google.com/compute/docs/zones#available) in which the cluster's nodes should be located. This field provides a default value if [NodePool.Locations](https://cloud.google.com/kubernetes-engine/docs/reference/rest/v1/projects.locations.clusters.nodePools#NodePool.FIELDS.locations) are not specified during node pool creation. Warning: changing cluster locations will update the [NodePool.Locations](https://cloud.google.com/kubernetes-engine/docs/reference/rest/v1/projects.locations.clusters.nodePools#NodePool.FIELDS.locations) of all node pools and will result in nodes being added and/or removed.
  final List<String>? locations,

  /// Logging configuration for the cluster.
  final LoggingConfigResponse? loggingConfig,

  /// The logging service the cluster should use to write logs. Currently available options: * `logging.googleapis.com/kubernetes` - The Cloud Logging service with a Kubernetes-native resource model * `logging.googleapis.com` - The legacy Cloud Logging service (no longer available as of GKE 1.15). * `none` - no logs will be exported from the cluster. If left as an empty string,`logging.googleapis.com/kubernetes` will be used for GKE 1.14+ or `logging.googleapis.com` for earlier versions.
  final String? loggingService,

  /// Configure the maintenance policy for this cluster.
  final MaintenancePolicyResponse? maintenancePolicy,

  /// The authentication information for accessing the master endpoint. If unspecified, the defaults are used: For clusters before v1.12, if master_auth is unspecified, `username` will be set to "admin", a random password will be generated, and a client certificate will be issued.
  final MasterAuthResponse? masterAuth,

  /// The configuration options for master authorized networks feature.
  final MasterAuthorizedNetworksConfigResponse? masterAuthorizedNetworksConfig,

  /// Configuration for issuance of mTLS keys and certificates to Kubernetes pods.
  final MeshCertificatesResponse? meshCertificates,

  /// Monitoring configuration for the cluster.
  final MonitoringConfigResponse? monitoringConfig,

  /// The monitoring service the cluster should use to write metrics. Currently available options: * "monitoring.googleapis.com/kubernetes" - The Cloud Monitoring service with a Kubernetes-native resource model * `monitoring.googleapis.com` - The legacy Cloud Monitoring service (no longer available as of GKE 1.15). * `none` - No metrics will be exported from the cluster. If left as an empty string,`monitoring.googleapis.com/kubernetes` will be used for GKE 1.14+ or `monitoring.googleapis.com` for earlier versions.
  final String? monitoringService,

  /// The name of this cluster. The name must be unique within this project and location (e.g. zone or region), and can be up to 40 characters with the following restrictions: * Lowercase letters, numbers, and hyphens only. * Must start with a letter. * Must end with a number or a letter.
  final String? name,

  /// The name of the Google Compute Engine [network](https://cloud.google.com/compute/docs/networks-and-firewalls#networks) to which the cluster is connected. If left unspecified, the `default` network will be used.
  final String? network,

  /// Configuration for cluster networking.
  final NetworkConfigResponse? networkConfig,

  /// Configuration options for the NetworkPolicy feature.
  final NetworkPolicyResponse? networkPolicy,

  /// Parameters used in creating the cluster's nodes. For requests, this field should only be used in lieu of a "node_pool" object, since this configuration (along with the "initial_node_count") will be used to create a "NodePool" object with an auto-generated name. Do not use this and a node_pool at the same time. For responses, this field will be populated with the node configuration of the first node pool. (For configuration of each node pool, see `node_pool.config`) If unspecified, the defaults are used. This field is deprecated, use node_pool.config instead.
  final NodeConfigResponse? nodeConfig,

  /// [Output only] The size of the address space on each node for hosting containers. This is provisioned from within the `container_ipv4_cidr` range. This field will only be set when cluster is in route-based network mode.
  final int? nodeIpv4CidrSize,

  /// Node pool configs that apply to all auto-provisioned node pools in autopilot clusters and node auto-provisioning enabled clusters.
  final NodePoolAutoConfigResponse? nodePoolAutoConfig,

  /// Default NodePool settings for the entire cluster. These settings are overridden if specified on the specific NodePool object.
  final NodePoolDefaultsResponse? nodePoolDefaults,

  /// The node pools associated with this cluster. This field should not be set if "node_config" or "initial_node_count" are specified.
  final List<NodePoolResponse>? nodePools,

  /// Notification configuration of the cluster.
  final NotificationConfigResponse? notificationConfig,

  /// The configuration of the parent product of the cluster. This field is used by Google internal products that are built on top of the GKE cluster and take the ownership of the cluster.
  final ParentProductConfigResponse? parentProductConfig,

  /// Configuration for private cluster.
  final PrivateClusterConfigResponse? privateClusterConfig,

  /// Release channel configuration. If left unspecified on cluster creation and a version is specified, the cluster is enrolled in the most mature release channel where the version is available (first checking STABLE, then REGULAR, and finally RAPID). Otherwise, if no release channel configuration and no version is specified, the cluster is enrolled in the REGULAR channel with its default version.
  final ReleaseChannelResponse? releaseChannel,

  /// The resource labels for the cluster to use to annotate any related Google Compute Engine resources.
  final Map<String, String>? resourceLabels,

  /// Configuration for exporting resource usages. Resource usage export is disabled when this config is unspecified.
  final ResourceUsageExportConfigResponse? resourceUsageExportConfig,

  /// Enable/Disable Security Posture API features for the cluster.
  final SecurityPostureConfigResponse? securityPostureConfig,

  /// [Output only] Server-defined URL for the resource.
  final String? selfLink,

  /// [Output only] The IP address range of the Kubernetes services in this cluster, in [CIDR](http://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing) notation (e.g. `1.2.3.4/29`). Service addresses are typically put in the last `/16` from the container CIDR.
  final String? servicesIpv4Cidr,

  /// Shielded Nodes configuration.
  final ShieldedNodesResponse? shieldedNodes,

  /// [Output only] The current status of this cluster.
  final String? status,

  /// [Output only] Deprecated. Use conditions instead. Additional information about the current status of this cluster, if available.
  final String? statusMessage,

  /// The name of the Google Compute Engine [subnetwork](https://cloud.google.com/compute/docs/subnetworks) to which the cluster is connected.
  final String? subnetwork,

  /// [Output only] The IP address range of the Cloud TPUs in this cluster, in [CIDR](http://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing) notation (e.g. `1.2.3.4/29`).
  final String? tpuIpv4CidrBlock,

  /// Cluster-level Vertical Pod Autoscaling configuration.
  final VerticalPodAutoscalingResponse? verticalPodAutoscaling,

  /// Configuration for the use of Kubernetes Service Accounts in GCP IAM policies.
  final WorkloadIdentityConfigResponse? workloadIdentityConfig,

  /// [Output only] The name of the Google Compute Engine [zone](https://cloud.google.com/compute/docs/zones#available) in which the cluster resides. This field is deprecated, use location instead.
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonsConfig': ?addonsConfig?.toMap(),
      'authenticatorGroupsConfig': ?authenticatorGroupsConfig?.toMap(),
      'autopilot': ?autopilot?.toMap(),
      'autoscaling': ?autoscaling?.toMap(),
      'binaryAuthorization': ?binaryAuthorization?.toMap(),
      'clusterIpv4Cidr': ?clusterIpv4Cidr,
      'conditions': ?switch (conditions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            StatusConditionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'confidentialNodes': ?confidentialNodes?.toMap(),
      'costManagementConfig': ?costManagementConfig?.toMap(),
      'createTime': ?createTime,
      'currentMasterVersion': ?currentMasterVersion,
      'currentNodeCount': ?currentNodeCount,
      'currentNodeVersion': ?currentNodeVersion,
      'databaseEncryption': ?databaseEncryption?.toMap(),
      'defaultMaxPodsConstraint': ?defaultMaxPodsConstraint?.toMap(),
      'description': ?description,
      'enableK8sBetaApis': ?enableK8sBetaApis?.toMap(),
      'enableKubernetesAlpha': ?enableKubernetesAlpha,
      'enableTpu': ?enableTpu,
      'endpoint': ?endpoint,
      'enterpriseConfig': ?enterpriseConfig?.toMap(),
      'etag': ?etag,
      'expireTime': ?expireTime,
      'fleet': ?fleet?.toMap(),
      'identityServiceConfig': ?identityServiceConfig?.toMap(),
      'initialClusterVersion': ?initialClusterVersion,
      'initialNodeCount': ?initialNodeCount,
      'instanceGroupUrls': ?instanceGroupUrls,
      'ipAllocationPolicy': ?ipAllocationPolicy?.toMap(),
      'labelFingerprint': ?labelFingerprint,
      'legacyAbac': ?legacyAbac?.toMap(),
      'location': ?location,
      'locations': ?locations,
      'loggingConfig': ?loggingConfig?.toMap(),
      'loggingService': ?loggingService,
      'maintenancePolicy': ?maintenancePolicy?.toMap(),
      'masterAuth': ?masterAuth?.toMap(),
      'masterAuthorizedNetworksConfig': ?masterAuthorizedNetworksConfig
          ?.toMap(),
      'meshCertificates': ?meshCertificates?.toMap(),
      'monitoringConfig': ?monitoringConfig?.toMap(),
      'monitoringService': ?monitoringService,
      'name': ?name,
      'network': ?network,
      'networkConfig': ?networkConfig?.toMap(),
      'networkPolicy': ?networkPolicy?.toMap(),
      'nodeConfig': ?nodeConfig?.toMap(),
      'nodeIpv4CidrSize': ?nodeIpv4CidrSize,
      'nodePoolAutoConfig': ?nodePoolAutoConfig?.toMap(),
      'nodePoolDefaults': ?nodePoolDefaults?.toMap(),
      'nodePools': ?switch (nodePools) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<NodePoolResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'notificationConfig': ?notificationConfig?.toMap(),
      'parentProductConfig': ?parentProductConfig?.toMap(),
      'privateClusterConfig': ?privateClusterConfig?.toMap(),
      'releaseChannel': ?releaseChannel?.toMap(),
      'resourceLabels': ?resourceLabels,
      'resourceUsageExportConfig': ?resourceUsageExportConfig?.toMap(),
      'securityPostureConfig': ?securityPostureConfig?.toMap(),
      'selfLink': ?selfLink,
      'servicesIpv4Cidr': ?servicesIpv4Cidr,
      'shieldedNodes': ?shieldedNodes?.toMap(),
      'status': ?status,
      'statusMessage': ?statusMessage,
      'subnetwork': ?subnetwork,
      'tpuIpv4CidrBlock': ?tpuIpv4CidrBlock,
      'verticalPodAutoscaling': ?verticalPodAutoscaling?.toMap(),
      'workloadIdentityConfig': ?workloadIdentityConfig?.toMap(),
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonsConfig: pulumi.decodeNullableObject(
        map['addonsConfig'],
        AddonsConfigResponse.fromMap,
      ),
      authenticatorGroupsConfig: pulumi.decodeNullableObject(
        map['authenticatorGroupsConfig'],
        AuthenticatorGroupsConfigResponse.fromMap,
      ),
      autopilot: pulumi.decodeNullableObject(
        map['autopilot'],
        AutopilotResponse.fromMap,
      ),
      autoscaling: pulumi.decodeNullableObject(
        map['autoscaling'],
        ClusterAutoscalingResponse.fromMap,
      ),
      binaryAuthorization: pulumi.decodeNullableObject(
        map['binaryAuthorization'],
        BinaryAuthorizationResponse.fromMap,
      ),
      clusterIpv4Cidr: pulumi.decodeOptional(
        map['clusterIpv4Cidr'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeOptional(
        map['conditions'],
        (value) =>
            pulumi.decodeObjectList(value, StatusConditionResponse.fromMap),
      ),
      confidentialNodes: pulumi.decodeNullableObject(
        map['confidentialNodes'],
        ConfidentialNodesResponse.fromMap,
      ),
      costManagementConfig: pulumi.decodeNullableObject(
        map['costManagementConfig'],
        CostManagementConfigResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      currentMasterVersion: pulumi.decodeOptional(
        map['currentMasterVersion'],
        pulumi.decodeString,
      ),
      currentNodeCount: pulumi.decodeOptional(
        map['currentNodeCount'],
        pulumi.decodeInt,
      ),
      currentNodeVersion: pulumi.decodeOptional(
        map['currentNodeVersion'],
        pulumi.decodeString,
      ),
      databaseEncryption: pulumi.decodeNullableObject(
        map['databaseEncryption'],
        DatabaseEncryptionResponse.fromMap,
      ),
      defaultMaxPodsConstraint: pulumi.decodeNullableObject(
        map['defaultMaxPodsConstraint'],
        MaxPodsConstraintResponse.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enableK8sBetaApis: pulumi.decodeNullableObject(
        map['enableK8sBetaApis'],
        K8sBetaAPIConfigResponse.fromMap,
      ),
      enableKubernetesAlpha: pulumi.decodeOptional(
        map['enableKubernetesAlpha'],
        pulumi.decodeBool,
      ),
      enableTpu: pulumi.decodeOptional(map['enableTpu'], pulumi.decodeBool),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      enterpriseConfig: pulumi.decodeNullableObject(
        map['enterpriseConfig'],
        EnterpriseConfigResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      fleet: pulumi.decodeNullableObject(map['fleet'], FleetResponse.fromMap),
      identityServiceConfig: pulumi.decodeNullableObject(
        map['identityServiceConfig'],
        IdentityServiceConfigResponse.fromMap,
      ),
      initialClusterVersion: pulumi.decodeOptional(
        map['initialClusterVersion'],
        pulumi.decodeString,
      ),
      initialNodeCount: pulumi.decodeOptional(
        map['initialNodeCount'],
        pulumi.decodeInt,
      ),
      instanceGroupUrls: pulumi.decodeOptional(
        map['instanceGroupUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipAllocationPolicy: pulumi.decodeNullableObject(
        map['ipAllocationPolicy'],
        IPAllocationPolicyResponse.fromMap,
      ),
      labelFingerprint: pulumi.decodeOptional(
        map['labelFingerprint'],
        pulumi.decodeString,
      ),
      legacyAbac: pulumi.decodeNullableObject(
        map['legacyAbac'],
        LegacyAbacResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      locations: pulumi.decodeOptional(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loggingConfig: pulumi.decodeNullableObject(
        map['loggingConfig'],
        LoggingConfigResponse.fromMap,
      ),
      loggingService: pulumi.decodeOptional(
        map['loggingService'],
        pulumi.decodeString,
      ),
      maintenancePolicy: pulumi.decodeNullableObject(
        map['maintenancePolicy'],
        MaintenancePolicyResponse.fromMap,
      ),
      masterAuth: pulumi.decodeNullableObject(
        map['masterAuth'],
        MasterAuthResponse.fromMap,
      ),
      masterAuthorizedNetworksConfig: pulumi.decodeNullableObject(
        map['masterAuthorizedNetworksConfig'],
        MasterAuthorizedNetworksConfigResponse.fromMap,
      ),
      meshCertificates: pulumi.decodeNullableObject(
        map['meshCertificates'],
        MeshCertificatesResponse.fromMap,
      ),
      monitoringConfig: pulumi.decodeNullableObject(
        map['monitoringConfig'],
        MonitoringConfigResponse.fromMap,
      ),
      monitoringService: pulumi.decodeOptional(
        map['monitoringService'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      networkConfig: pulumi.decodeNullableObject(
        map['networkConfig'],
        NetworkConfigResponse.fromMap,
      ),
      networkPolicy: pulumi.decodeNullableObject(
        map['networkPolicy'],
        NetworkPolicyResponse.fromMap,
      ),
      nodeConfig: pulumi.decodeNullableObject(
        map['nodeConfig'],
        NodeConfigResponse.fromMap,
      ),
      nodeIpv4CidrSize: pulumi.decodeOptional(
        map['nodeIpv4CidrSize'],
        pulumi.decodeInt,
      ),
      nodePoolAutoConfig: pulumi.decodeNullableObject(
        map['nodePoolAutoConfig'],
        NodePoolAutoConfigResponse.fromMap,
      ),
      nodePoolDefaults: pulumi.decodeNullableObject(
        map['nodePoolDefaults'],
        NodePoolDefaultsResponse.fromMap,
      ),
      nodePools: pulumi.decodeOptional(
        map['nodePools'],
        (value) => pulumi.decodeObjectList(value, NodePoolResponse.fromMap),
      ),
      notificationConfig: pulumi.decodeNullableObject(
        map['notificationConfig'],
        NotificationConfigResponse.fromMap,
      ),
      parentProductConfig: pulumi.decodeNullableObject(
        map['parentProductConfig'],
        ParentProductConfigResponse.fromMap,
      ),
      privateClusterConfig: pulumi.decodeNullableObject(
        map['privateClusterConfig'],
        PrivateClusterConfigResponse.fromMap,
      ),
      releaseChannel: pulumi.decodeNullableObject(
        map['releaseChannel'],
        ReleaseChannelResponse.fromMap,
      ),
      resourceLabels: pulumi.decodeOptional(
        map['resourceLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceUsageExportConfig: pulumi.decodeNullableObject(
        map['resourceUsageExportConfig'],
        ResourceUsageExportConfigResponse.fromMap,
      ),
      securityPostureConfig: pulumi.decodeNullableObject(
        map['securityPostureConfig'],
        SecurityPostureConfigResponse.fromMap,
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      servicesIpv4Cidr: pulumi.decodeOptional(
        map['servicesIpv4Cidr'],
        pulumi.decodeString,
      ),
      shieldedNodes: pulumi.decodeNullableObject(
        map['shieldedNodes'],
        ShieldedNodesResponse.fromMap,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptional(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      subnetwork: pulumi.decodeOptional(map['subnetwork'], pulumi.decodeString),
      tpuIpv4CidrBlock: pulumi.decodeOptional(
        map['tpuIpv4CidrBlock'],
        pulumi.decodeString,
      ),
      verticalPodAutoscaling: pulumi.decodeNullableObject(
        map['verticalPodAutoscaling'],
        VerticalPodAutoscalingResponse.fromMap,
      ),
      workloadIdentityConfig: pulumi.decodeNullableObject(
        map['workloadIdentityConfig'],
        WorkloadIdentityConfigResponse.fromMap,
      ),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
