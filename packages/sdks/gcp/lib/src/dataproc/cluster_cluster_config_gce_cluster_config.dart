// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_cluster_config_gce_cluster_config_confidential_instance_config.dart';
import 'cluster_cluster_config_gce_cluster_config_multi_zone_config.dart';
import 'cluster_cluster_config_gce_cluster_config_node_group_affinity.dart';
import 'cluster_cluster_config_gce_cluster_config_reservation_affinity.dart';
import 'cluster_cluster_config_gce_cluster_config_shielded_instance_config.dart';

class const ClusterClusterConfigGceClusterConfig({
  /// Confidential Instance Config for clusters using [Confidential VMs](https://cloud.google.com/dataproc/docs/concepts/configuring-clusters/confidential-compute)
  final pulumi.Input<
    ClusterClusterConfigGceClusterConfigConfidentialInstanceConfig?
  >?
  confidentialInstanceConfig,

  /// By default, clusters are not restricted to internal IP addresses,
  /// and will have ephemeral external IP addresses assigned to each instance. If set to true, all
  /// instances in the cluster will only have internal IP addresses. Note: Private Google Access
  /// (also known as `privateIpGoogleAccess`) must be enabled on the subnetwork that the cluster
  /// will be launched in.
  final pulumi.Input<bool?>? internalIpOnly,

  /// A map of the Compute Engine metadata entries to add to all instances
  /// (see [Project and instance metadata](https://cloud.google.com/compute/docs/storing-retrieving-metadata#project_and_instance_metadata)).
  final pulumi.Input<Map<String, String>?>? metadata,

  /// Configuration for multi-zonal clusters that can create instances across multiple Zones within the Region.
  /// Structure defined below.
  ///
  /// - - -
  final pulumi.Input<ClusterClusterConfigGceClusterConfigMultiZoneConfig?>?
  multiZoneConfig,

  /// The name or selfLink of the Google Compute Engine
  /// network to the cluster will be part of. Conflicts with `subnetwork`.
  /// If neither is specified, this defaults to the "default" network.
  final pulumi.Input<String?>? network,

  /// Node Group Affinity for sole-tenant clusters.
  final pulumi.Input<ClusterClusterConfigGceClusterConfigNodeGroupAffinity?>?
  nodeGroupAffinity,

  /// Reservation Affinity for consuming zonal reservation.
  final pulumi.Input<ClusterClusterConfigGceClusterConfigReservationAffinity?>?
  reservationAffinity,

  /// A map of resource manager tags to add to all instances.
  /// Keys must be in the format `tagKeys/{tag_key_id}` and values in the format `tagValues/{tag_value_id}`
  /// (see [Secure tags](https://cloud.google.com/dataproc/docs/guides/use-secure-tags)).
  final pulumi.Input<Map<String, String>?>? resourceManagerTags,

  /// The service account to be used by the Node VMs.
  /// If not specified, the "default" service account is used.
  final pulumi.Input<String?>? serviceAccount,

  /// The set of Google API scopes
  /// to be made available on all of the node VMs under the `serviceAccount`
  /// specified. Both OAuth2 URLs and gcloud
  /// short names are supported. To allow full access to all Cloud APIs, use the
  /// `cloud-platform` scope. See a complete list of scopes [here](https://cloud.google.com/sdk/gcloud/reference/alpha/compute/instances/set-scopes#--scopes).
  final pulumi.Input<List<String>?>? serviceAccountScopes,

  /// Shielded Instance Config for clusters using [Compute Engine Shielded VMs](https://cloud.google.com/security/shielded-cloud/shielded-vm).
  final pulumi.Input<
    ClusterClusterConfigGceClusterConfigShieldedInstanceConfig?
  >?
  shieldedInstanceConfig,

  /// The name or selfLink of the Google Compute Engine
  /// subnetwork the cluster will be part of. Conflicts with `network`.
  final pulumi.Input<String?>? subnetwork,

  /// The list of instance tags applied to instances in the cluster.
  /// Tags are used to identify valid sources or targets for network firewalls.
  final pulumi.Input<List<String>?>? tags,

  /// The GCP zone where your data is stored and used (i.e. where
  /// the master and the worker nodes will be created in). If `region` is set to 'global' (default)
  /// then `zone` is mandatory, otherwise GCP is able to make use of [Auto Zone Placement](https://cloud.google.com/dataproc/docs/concepts/auto-zone)
  /// to determine this automatically for you.
  /// Note: This setting additionally determines and restricts
  /// which computing resources are available for use with other configs such as
  /// `cluster_config.master_config.machine_type` and `cluster_config.worker_config.machine_type`.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidentialInstanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigGceClusterConfigConfidentialInstanceConfig,
            Map<String, dynamic>
          >(confidentialInstanceConfig, (value) => value.toMap()),
      'internalIpOnly': ?internalIpOnly,
      'metadata': ?metadata,
      'multiZoneConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigGceClusterConfigMultiZoneConfig,
            Map<String, dynamic>
          >(multiZoneConfig, (value) => value.toMap()),
      'network': ?network,
      'nodeGroupAffinity':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigGceClusterConfigNodeGroupAffinity,
            Map<String, dynamic>
          >(nodeGroupAffinity, (value) => value.toMap()),
      'reservationAffinity':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigGceClusterConfigReservationAffinity,
            Map<String, dynamic>
          >(reservationAffinity, (value) => value.toMap()),
      'resourceManagerTags': ?resourceManagerTags,
      'serviceAccount': ?serviceAccount,
      'serviceAccountScopes': ?serviceAccountScopes,
      'shieldedInstanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigGceClusterConfigShieldedInstanceConfig,
            Map<String, dynamic>
          >(shieldedInstanceConfig, (value) => value.toMap()),
      'subnetwork': ?subnetwork,
      'tags': ?tags,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidentialInstanceConfig: pulumi.decodeOptionalObjectInput(
        map['confidentialInstanceConfig'],
        ClusterClusterConfigGceClusterConfigConfidentialInstanceConfig.fromMap,
      ),
      internalIpOnly: pulumi.decodeOptionalInput(
        map['internalIpOnly'],
        pulumi.decodeBool,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      multiZoneConfig: pulumi.decodeOptionalObjectInput(
        map['multiZoneConfig'],
        ClusterClusterConfigGceClusterConfigMultiZoneConfig.fromMap,
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      nodeGroupAffinity: pulumi.decodeOptionalObjectInput(
        map['nodeGroupAffinity'],
        ClusterClusterConfigGceClusterConfigNodeGroupAffinity.fromMap,
      ),
      reservationAffinity: pulumi.decodeOptionalObjectInput(
        map['reservationAffinity'],
        ClusterClusterConfigGceClusterConfigReservationAffinity.fromMap,
      ),
      resourceManagerTags: pulumi.decodeOptionalInput(
        map['resourceManagerTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      serviceAccountScopes: pulumi.decodeOptionalInput(
        map['serviceAccountScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      shieldedInstanceConfig: pulumi.decodeOptionalObjectInput(
        map['shieldedInstanceConfig'],
        ClusterClusterConfigGceClusterConfigShieldedInstanceConfig.fromMap,
      ),
      subnetwork: pulumi.decodeOptionalInput(
        map['subnetwork'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
