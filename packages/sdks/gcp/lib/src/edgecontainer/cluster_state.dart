// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_authorization.dart';
import 'cluster_control_plane.dart';
import 'cluster_control_plane_encryption.dart';
import 'cluster_fleet.dart';
import 'cluster_maintenance_event.dart';
import 'cluster_maintenance_policy.dart';
import 'cluster_networking.dart';
import 'cluster_system_addons_config.dart';

/// Input properties used for looking up and filtering Cluster resources.
class const ClusterState({
  /// RBAC policy that will be applied and managed by GEC.
  /// Structure is documented below.
  final pulumi.Input<ClusterAuthorization?>? authorization,

  /// The PEM-encoded public certificate of the cluster's CA.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? clusterCaCertificate,

  /// The configuration of the cluster control plane.
  /// Structure is documented below.
  final pulumi.Input<ClusterControlPlane?>? controlPlane,

  /// Remote control plane disk encryption options. This field is only used when
  /// enabling CMEK support.
  /// Structure is documented below.
  final pulumi.Input<ClusterControlPlaneEncryption?>? controlPlaneEncryption,

  /// The control plane release version.
  final pulumi.Input<String?>? controlPlaneVersion,

  /// (Output)
  /// The time when the maintenance event request was created.
  final pulumi.Input<String?>? createTime,

  /// The default maximum number of pods per node used if a maximum value is not
  /// specified explicitly for a node pool in this cluster. If unspecified, the
  /// Kubernetes default value will be used.
  final pulumi.Input<int?>? defaultMaxPodsPerNode,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// The IP address of the Kubernetes API server.
  final pulumi.Input<String?>? endpoint,

  /// Address pools for cluster data plane external load balancing.
  final pulumi.Input<List<String>?>? externalLoadBalancerIpv4AddressPools,

  /// Fleet related configuration.
  /// Fleets are a Google Cloud concept for logically organizing clusters,
  /// letting you use and manage multi-cluster capabilities and apply
  /// consistent policies across your systems.
  /// Structure is documented below.
  final pulumi.Input<ClusterFleet?>? fleet,

  /// User-defined labels for the edgecloud cluster.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location of the resource.
  final pulumi.Input<String?>? location,

  /// All the maintenance events scheduled for the cluster, including the ones
  /// ongoing, planned for the future and done in the past (up to 90 days).
  /// Structure is documented below.
  final pulumi.Input<List<ClusterMaintenanceEvent>?>? maintenanceEvents,

  /// Cluster-wide maintenance policy configuration.
  /// Structure is documented below.
  final pulumi.Input<ClusterMaintenancePolicy?>? maintenancePolicy,

  /// The GDCE cluster name.
  final pulumi.Input<String?>? name,

  /// Fleet related configuration.
  /// Fleets are a Google Cloud concept for logically organizing clusters,
  /// letting you use and manage multi-cluster capabilities and apply
  /// consistent policies across your systems.
  /// Structure is documented below.
  final pulumi.Input<ClusterNetworking?>? networking,

  /// The lowest release version among all worker nodes. This field can be empty
  /// if the cluster does not have any worker nodes.
  final pulumi.Input<String?>? nodeVersion,

  /// The port number of the Kubernetes API server.
  final pulumi.Input<int?>? port,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// The release channel a cluster is subscribed to.
  /// Possible values are: `RELEASE_CHANNEL_UNSPECIFIED`, `NONE`, `REGULAR`.
  final pulumi.Input<String?>? releaseChannel,

  /// Indicates the status of the cluster.
  final pulumi.Input<String?>? status,

  /// Config that customers are allowed to define for GDCE system add-ons.
  /// Structure is documented below.
  final pulumi.Input<ClusterSystemAddonsConfig?>? systemAddonsConfig,

  /// The target cluster version. For example: "1.5.0".
  final pulumi.Input<String?>? targetVersion,

  /// (Output)
  /// The time when the maintenance event message was updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorization':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterAuthorization,
            Map<String, dynamic>
          >(authorization, (value) => value.toMap()),
      'clusterCaCertificate': ?clusterCaCertificate,
      'controlPlane':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterControlPlane,
            Map<String, dynamic>
          >(controlPlane, (value) => value.toMap()),
      'controlPlaneEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterControlPlaneEncryption,
            Map<String, dynamic>
          >(controlPlaneEncryption, (value) => value.toMap()),
      'controlPlaneVersion': ?controlPlaneVersion,
      'createTime': ?createTime,
      'defaultMaxPodsPerNode': ?defaultMaxPodsPerNode,
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'endpoint': ?endpoint,
      'externalLoadBalancerIpv4AddressPools':
          ?externalLoadBalancerIpv4AddressPools,
      'fleet':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterFleet,
            Map<String, dynamic>
          >(fleet, (value) => value.toMap()),
      'labels': ?labels,
      'location': ?location,
      'maintenanceEvents':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterMaintenanceEvent>,
            List<Map<String, dynamic>>
          >(
            maintenanceEvents,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterMaintenanceEvent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maintenancePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterMaintenancePolicy,
            Map<String, dynamic>
          >(maintenancePolicy, (value) => value.toMap()),
      'name': ?name,
      'networking':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNetworking,
            Map<String, dynamic>
          >(networking, (value) => value.toMap()),
      'nodeVersion': ?nodeVersion,
      'port': ?port,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'releaseChannel': ?releaseChannel,
      'status': ?status,
      'systemAddonsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterSystemAddonsConfig,
            Map<String, dynamic>
          >(systemAddonsConfig, (value) => value.toMap()),
      'targetVersion': ?targetVersion,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorization: pulumi.decodeOptionalObjectInput(
        map['authorization'],
        ClusterAuthorization.fromMap,
      ),
      clusterCaCertificate: pulumi.decodeOptionalInput(
        map['clusterCaCertificate'],
        pulumi.decodeString,
      ),
      controlPlane: pulumi.decodeOptionalObjectInput(
        map['controlPlane'],
        ClusterControlPlane.fromMap,
      ),
      controlPlaneEncryption: pulumi.decodeOptionalObjectInput(
        map['controlPlaneEncryption'],
        ClusterControlPlaneEncryption.fromMap,
      ),
      controlPlaneVersion: pulumi.decodeOptionalInput(
        map['controlPlaneVersion'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      defaultMaxPodsPerNode: pulumi.decodeOptionalInput(
        map['defaultMaxPodsPerNode'],
        pulumi.decodeInt,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      externalLoadBalancerIpv4AddressPools: pulumi.decodeOptionalInput(
        map['externalLoadBalancerIpv4AddressPools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fleet: pulumi.decodeOptionalObjectInput(
        map['fleet'],
        ClusterFleet.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maintenanceEvents: pulumi.decodeOptionalInput(
        map['maintenanceEvents'],
        (value) =>
            pulumi.decodeObjectList(value, ClusterMaintenanceEvent.fromMap),
      ),
      maintenancePolicy: pulumi.decodeOptionalObjectInput(
        map['maintenancePolicy'],
        ClusterMaintenancePolicy.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networking: pulumi.decodeOptionalObjectInput(
        map['networking'],
        ClusterNetworking.fromMap,
      ),
      nodeVersion: pulumi.decodeOptionalInput(
        map['nodeVersion'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      releaseChannel: pulumi.decodeOptionalInput(
        map['releaseChannel'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      systemAddonsConfig: pulumi.decodeOptionalObjectInput(
        map['systemAddonsConfig'],
        ClusterSystemAddonsConfig.fromMap,
      ),
      targetVersion: pulumi.decodeOptionalInput(
        map['targetVersion'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
