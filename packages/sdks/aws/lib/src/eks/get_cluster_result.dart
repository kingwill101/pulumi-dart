// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_access_config.dart';
import 'get_cluster_certificate_authority.dart';
import 'get_cluster_compute_config.dart';
import 'get_cluster_control_plane_scaling_config.dart';
import 'get_cluster_identity.dart';
import 'get_cluster_kube_api_server_config.dart';
import 'get_cluster_kube_controller_manager_config.dart';
import 'get_cluster_kube_scheduler_config.dart';
import 'get_cluster_kubernetes_network_config.dart';
import 'get_cluster_outpost_config.dart';
import 'get_cluster_remote_network_config.dart';
import 'get_cluster_storage_config.dart';
import 'get_cluster_upgrade_policy.dart';
import 'get_cluster_vpc_config.dart';
import 'get_cluster_zonal_shift_config.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  /// Configuration block for access config.
  final List<GetClusterAccessConfig>? accessConfigs,

  /// ARN of the cluster.
  final String? arn,

  /// Nested attribute containing `certificate-authority-data` for your cluster.
  final List<GetClusterCertificateAuthority>? certificateAuthorities,

  /// The ID of your local Amazon EKS cluster on the AWS Outpost. This attribute isn't available for an AWS EKS cluster on AWS cloud.
  final String? clusterId,

  /// Nested attribute containing compute capability configuration for EKS Auto Mode enabled cluster.
  final List<GetClusterComputeConfig>? computeConfigs,

  /// Configuration block for the control plane scaling tier. See [EKS Provisioned Control Plane](https://docs.aws.amazon.com/eks/latest/userguide/eks-provisioned-control-plane-getting-started.html) for more information.
  final List<GetClusterControlPlaneScalingConfig>? controlPlaneScalingConfigs,

  /// Unix epoch time stamp in seconds for when the cluster was created.
  final String? createdAt,

  /// Whether deletion protection for the cluster is enabled.
  final bool? deletionProtection,

  /// The enabled control plane logs.
  final List<String>? enabledClusterLogTypes,

  /// Endpoint for your Kubernetes API server.
  final String? endpoint,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Nested attribute containing identity provider information for your cluster. Only available on Kubernetes version 1.13 and 1.14 clusters created or upgraded on or after September 3, 2019. For an example using this information to enable IAM Roles for Service Accounts, see the `aws.eks.Cluster` resource documentation.
  final List<GetClusterIdentity>? identities,

  /// Configuration for the Kubernetes API server.
  final List<GetClusterKubeApiServerConfig>? kubeApiServerConfigs,

  /// Configuration for the Kubernetes controller manager.
  final List<GetClusterKubeControllerManagerConfig>?
  kubeControllerManagerConfigs,

  /// Configuration for the Kubernetes scheduler.
  final List<GetClusterKubeSchedulerConfig>? kubeSchedulerConfigs,

  /// Nested list containing Kubernetes Network Configuration.
  final List<GetClusterKubernetesNetworkConfig>? kubernetesNetworkConfigs,

  /// The name of the resource (e.g., `cpu`, `memory`).
  final String? name,

  /// Contains Outpost Configuration.
  final List<GetClusterOutpostConfig>? outpostConfigs,

  /// Platform version for the cluster.
  final String? platformVersion,
  final String? region,

  /// Contains remote network configuration for EKS Hybrid Nodes.
  final List<GetClusterRemoteNetworkConfig>? remoteNetworkConfigs,

  /// ARN of the IAM role that provides permissions for the Kubernetes control plane to make calls to AWS API operations on your behalf.
  final String? roleArn,

  /// Status of the EKS cluster. One of `CREATING`, `ACTIVE`, `DELETING`, `FAILED`.
  final String? status,

  /// Contains storage configuration for EKS Auto Mode enabled cluster.
  final List<GetClusterStorageConfig>? storageConfigs,

  /// Key-value map of resource tags.
  final Map<String, String>? tags,

  /// Configuration block for the support policy to use for the cluster.
  final List<GetClusterUpgradePolicy>? upgradePolicies,

  /// Kubernetes server version for the cluster.
  final String? version,

  /// Nested list containing VPC configuration for the cluster.
  final GetClusterVpcConfig? vpcConfig,

  /// Contains Zonal Shift Configuration.
  final List<GetClusterZonalShiftConfig>? zonalShiftConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessConfigs': ?switch (accessConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetClusterAccessConfig, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'arn': ?arn,
      'certificateAuthorities': ?switch (certificateAuthorities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterCertificateAuthority,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'clusterId': ?clusterId,
      'computeConfigs': ?switch (computeConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterComputeConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'controlPlaneScalingConfigs': ?switch (controlPlaneScalingConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterControlPlaneScalingConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createdAt': ?createdAt,
      'deletionProtection': ?deletionProtection,
      'enabledClusterLogTypes': ?enabledClusterLogTypes,
      'endpoint': ?endpoint,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetClusterIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'kubeApiServerConfigs': ?switch (kubeApiServerConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterKubeApiServerConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kubeControllerManagerConfigs': ?switch (kubeControllerManagerConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterKubeControllerManagerConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kubeSchedulerConfigs': ?switch (kubeSchedulerConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterKubeSchedulerConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kubernetesNetworkConfigs': ?switch (kubernetesNetworkConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterKubernetesNetworkConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'outpostConfigs': ?switch (outpostConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterOutpostConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'platformVersion': ?platformVersion,
      'region': ?region,
      'remoteNetworkConfigs': ?switch (remoteNetworkConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterRemoteNetworkConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'roleArn': ?roleArn,
      'status': ?status,
      'storageConfigs': ?switch (storageConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterStorageConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
      'upgradePolicies': ?switch (upgradePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterUpgradePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'version': ?version,
      'vpcConfig': ?vpcConfig?.toMap(),
      'zonalShiftConfigs': ?switch (zonalShiftConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterZonalShiftConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessConfigs: pulumi.decodeOptional(
        map['accessConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterAccessConfig.fromMap),
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      certificateAuthorities: pulumi.decodeOptional(
        map['certificateAuthorities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterCertificateAuthority.fromMap,
        ),
      ),
      clusterId: pulumi.decodeOptional(map['clusterId'], pulumi.decodeString),
      computeConfigs: pulumi.decodeOptional(
        map['computeConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterComputeConfig.fromMap),
      ),
      controlPlaneScalingConfigs: pulumi.decodeOptional(
        map['controlPlaneScalingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterControlPlaneScalingConfig.fromMap,
        ),
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      deletionProtection: pulumi.decodeOptional(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      enabledClusterLogTypes: pulumi.decodeOptional(
        map['enabledClusterLogTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(value, GetClusterIdentity.fromMap),
      ),
      kubeApiServerConfigs: pulumi.decodeOptional(
        map['kubeApiServerConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterKubeApiServerConfig.fromMap,
        ),
      ),
      kubeControllerManagerConfigs: pulumi.decodeOptional(
        map['kubeControllerManagerConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterKubeControllerManagerConfig.fromMap,
        ),
      ),
      kubeSchedulerConfigs: pulumi.decodeOptional(
        map['kubeSchedulerConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterKubeSchedulerConfig.fromMap,
        ),
      ),
      kubernetesNetworkConfigs: pulumi.decodeOptional(
        map['kubernetesNetworkConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterKubernetesNetworkConfig.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outpostConfigs: pulumi.decodeOptional(
        map['outpostConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterOutpostConfig.fromMap),
      ),
      platformVersion: pulumi.decodeOptional(
        map['platformVersion'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      remoteNetworkConfigs: pulumi.decodeOptional(
        map['remoteNetworkConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterRemoteNetworkConfig.fromMap,
        ),
      ),
      roleArn: pulumi.decodeOptional(map['roleArn'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      storageConfigs: pulumi.decodeOptional(
        map['storageConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterStorageConfig.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      upgradePolicies: pulumi.decodeOptional(
        map['upgradePolicies'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterUpgradePolicy.fromMap),
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      vpcConfig: pulumi.decodeNullableObject(
        map['vpcConfig'],
        GetClusterVpcConfig.fromMap,
      ),
      zonalShiftConfigs: pulumi.decodeOptional(
        map['zonalShiftConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterZonalShiftConfig.fromMap),
      ),
    );
  }
}
