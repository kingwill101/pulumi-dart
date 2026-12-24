// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_access_config.dart';
import 'cluster_certificate_authority.dart';
import 'cluster_compute_config.dart';
import 'cluster_control_plane_scaling_config.dart';
import 'cluster_encryption_config.dart';
import 'cluster_identity.dart';
import 'cluster_kube_api_server_config.dart';
import 'cluster_kube_controller_manager_config.dart';
import 'cluster_kube_scheduler_config.dart';
import 'cluster_kubernetes_network_config.dart';
import 'cluster_outpost_config.dart';
import 'cluster_remote_network_config.dart';
import 'cluster_storage_config.dart';
import 'cluster_upgrade_policy.dart';
import 'cluster_vpc_config.dart';
import 'cluster_zonal_shift_config.dart';

/// Input properties used for looking up and filtering Cluster resources.
class const ClusterState({
  /// Configuration block for the access config associated with your cluster, see [Amazon EKS Access Entries](https://docs.aws.amazon.com/eks/latest/userguide/access-entries.html). Detailed below.
  final pulumi.Input<ClusterAccessConfig?>? accessConfig,

  /// ARN of the cluster.
  final pulumi.Input<String?>? arn,

  /// Install default unmanaged add-ons, such as `aws-cni`, `kube-proxy`, and CoreDNS during cluster creation. If `false`, you must manually install desired add-ons. Changing this value will force a new cluster to be created. Defaults to `true`.
  final pulumi.Input<bool?>? bootstrapSelfManagedAddons,

  /// Attribute block containing `certificate-authority-data` for your cluster. Detailed below.
  final pulumi.Input<ClusterCertificateAuthority?>? certificateAuthority,

  /// The ID of your local Amazon EKS cluster on the AWS Outpost. This attribute isn't available for an AWS EKS cluster on AWS cloud.
  final pulumi.Input<String?>? clusterId,

  /// Configuration block with compute configuration for EKS Auto Mode. Detailed below.
  final pulumi.Input<ClusterComputeConfig?>? computeConfig,

  /// Configuration block for the control plane scaling tier. See [EKS Provisioned Control Plane](https://docs.aws.amazon.com/eks/latest/userguide/eks-provisioned-control-plane-getting-started.html) for more information. Detailed below.
  final pulumi.Input<ClusterControlPlaneScalingConfig?>?
  controlPlaneScalingConfig,

  /// Unix epoch timestamp in seconds for when the cluster was created.
  final pulumi.Input<String?>? createdAt,
  final pulumi.Input<List<String>?>? defaultAddonsToRemoves,

  /// Whether to enable deletion protection for the cluster. When enabled, the cluster cannot be deleted unless deletion protection is first disabled. Default: `false`.
  final pulumi.Input<bool?>? deletionProtection,

  /// List of the desired control plane logging to enable. For more information, see [Amazon EKS Control Plane Logging](https://docs.aws.amazon.com/eks/latest/userguide/control-plane-logs.html).
  final pulumi.Input<List<String>?>? enabledClusterLogTypes,

  /// Configuration block with encryption configuration for the cluster. Detailed below.
  final pulumi.Input<ClusterEncryptionConfig?>? encryptionConfig,

  /// Endpoint for your Kubernetes API server.
  final pulumi.Input<String?>? endpoint,

  /// Force version update by overriding upgrade-blocking readiness checks when updating a cluster.
  final pulumi.Input<bool?>? forceUpdateVersion,

  /// Attribute block containing identity provider information for your cluster. Only available on Kubernetes version 1.13 and 1.14 clusters created or upgraded on or after September 3, 2019. Detailed below.
  final pulumi.Input<List<ClusterIdentity>?>? identities,

  /// Configuration block for customizing the Kubernetes API server. Detailed below.
  final pulumi.Input<ClusterKubeApiServerConfig?>? kubeApiServerConfig,

  /// Configuration block for customizing the Kubernetes controller manager. Detailed below.
  final pulumi.Input<ClusterKubeControllerManagerConfig?>?
  kubeControllerManagerConfig,

  /// Configuration block for customizing the Kubernetes scheduler. Detailed below.
  final pulumi.Input<ClusterKubeSchedulerConfig?>? kubeSchedulerConfig,

  /// Configuration block with kubernetes network configuration for the cluster. Detailed below. If removed, the provider will only perform drift detection if a configuration value is provided.
  final pulumi.Input<ClusterKubernetesNetworkConfig?>? kubernetesNetworkConfig,

  /// Name of the cluster. Must be between 1-100 characters in length. Must begin with an alphanumeric character, and must only contain alphanumeric characters, dashes and underscores (`^[0-9A-Za-z][A-Za-z0-9\-_]*$`).
  final pulumi.Input<String?>? name,

  /// Configuration block representing the configuration of your local Amazon EKS cluster on an AWS Outpost. This block isn't available for creating Amazon EKS clusters on the AWS cloud.
  final pulumi.Input<ClusterOutpostConfig?>? outpostConfig,

  /// Platform version for the cluster.
  final pulumi.Input<String?>? platformVersion,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block with remote network configuration for EKS Hybrid Nodes. Detailed below.
  final pulumi.Input<ClusterRemoteNetworkConfig?>? remoteNetworkConfig,

  /// ARN of the IAM role that provides permissions for the Kubernetes control plane to make calls to AWS API operations on your behalf. Ensure the resource configuration includes explicit dependencies on the IAM Role permissions by adding `dependsOn` if using the `aws.iam.RolePolicy` resource or `aws.iam.RolePolicyAttachment` resource, otherwise EKS cannot delete EKS managed EC2 infrastructure such as Security Groups on EKS Cluster deletion.
  final pulumi.Input<String?>? roleArn,

  /// Status of the EKS cluster. One of `CREATING`, `ACTIVE`, `DELETING`, `FAILED`.
  final pulumi.Input<String?>? status,

  /// Configuration block with storage configuration for EKS Auto Mode. Detailed below.
  final pulumi.Input<ClusterStorageConfig?>? storageConfig,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Configuration block for the support policy to use for the cluster.  See upgradePolicy for details.
  final pulumi.Input<ClusterUpgradePolicy?>? upgradePolicy,

  /// Desired Kubernetes master version. If you do not specify a value, the latest available version at resource creation is used and no upgrades will occur except those automatically triggered by EKS. The value must be configured and increased to upgrade the version when desired. Downgrades are not supported by EKS.
  final pulumi.Input<String?>? version,

  /// Configuration block for the VPC associated with your cluster. Amazon EKS VPC resources have specific requirements to work properly with Kubernetes. For more information, see [Cluster VPC Considerations](https://docs.aws.amazon.com/eks/latest/userguide/network_reqs.html) and [Cluster Security Group Considerations](https://docs.aws.amazon.com/eks/latest/userguide/sec-group-reqs.html) in the Amazon EKS User Guide. Detailed below. Also contains attributes detailed in the Attributes section.
  ///
  /// The following arguments are optional:
  final pulumi.Input<ClusterVpcConfig?>? vpcConfig,

  /// Configuration block with zonal shift configuration for the cluster. Detailed below.
  final pulumi.Input<ClusterZonalShiftConfig?>? zonalShiftConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterAccessConfig,
            Map<String, dynamic>
          >(accessConfig, (value) => value.toMap()),
      'arn': ?arn,
      'bootstrapSelfManagedAddons': ?bootstrapSelfManagedAddons,
      'certificateAuthority':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterCertificateAuthority,
            Map<String, dynamic>
          >(certificateAuthority, (value) => value.toMap()),
      'clusterId': ?clusterId,
      'computeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterComputeConfig,
            Map<String, dynamic>
          >(computeConfig, (value) => value.toMap()),
      'controlPlaneScalingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterControlPlaneScalingConfig,
            Map<String, dynamic>
          >(controlPlaneScalingConfig, (value) => value.toMap()),
      'createdAt': ?createdAt,
      'defaultAddonsToRemoves': ?defaultAddonsToRemoves,
      'deletionProtection': ?deletionProtection,
      'enabledClusterLogTypes': ?enabledClusterLogTypes,
      'encryptionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterEncryptionConfig,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'endpoint': ?endpoint,
      'forceUpdateVersion': ?forceUpdateVersion,
      'identities':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterIdentity>,
            List<Map<String, dynamic>>
          >(
            identities,
            (value) =>
                pulumi.Input.encodeList<ClusterIdentity, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'kubeApiServerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterKubeApiServerConfig,
            Map<String, dynamic>
          >(kubeApiServerConfig, (value) => value.toMap()),
      'kubeControllerManagerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterKubeControllerManagerConfig,
            Map<String, dynamic>
          >(kubeControllerManagerConfig, (value) => value.toMap()),
      'kubeSchedulerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterKubeSchedulerConfig,
            Map<String, dynamic>
          >(kubeSchedulerConfig, (value) => value.toMap()),
      'kubernetesNetworkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterKubernetesNetworkConfig,
            Map<String, dynamic>
          >(kubernetesNetworkConfig, (value) => value.toMap()),
      'name': ?name,
      'outpostConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterOutpostConfig,
            Map<String, dynamic>
          >(outpostConfig, (value) => value.toMap()),
      'platformVersion': ?platformVersion,
      'region': ?region,
      'remoteNetworkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterRemoteNetworkConfig,
            Map<String, dynamic>
          >(remoteNetworkConfig, (value) => value.toMap()),
      'roleArn': ?roleArn,
      'status': ?status,
      'storageConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterStorageConfig,
            Map<String, dynamic>
          >(storageConfig, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'upgradePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterUpgradePolicy,
            Map<String, dynamic>
          >(upgradePolicy, (value) => value.toMap()),
      'version': ?version,
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterVpcConfig,
            Map<String, dynamic>
          >(vpcConfig, (value) => value.toMap()),
      'zonalShiftConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterZonalShiftConfig,
            Map<String, dynamic>
          >(zonalShiftConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessConfig: pulumi.decodeOptionalObjectInput(
        map['accessConfig'],
        ClusterAccessConfig.fromMap,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      bootstrapSelfManagedAddons: pulumi.decodeOptionalInput(
        map['bootstrapSelfManagedAddons'],
        pulumi.decodeBool,
      ),
      certificateAuthority: pulumi.decodeOptionalObjectInput(
        map['certificateAuthority'],
        ClusterCertificateAuthority.fromMap,
      ),
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      computeConfig: pulumi.decodeOptionalObjectInput(
        map['computeConfig'],
        ClusterComputeConfig.fromMap,
      ),
      controlPlaneScalingConfig: pulumi.decodeOptionalObjectInput(
        map['controlPlaneScalingConfig'],
        ClusterControlPlaneScalingConfig.fromMap,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      defaultAddonsToRemoves: pulumi.decodeOptionalInput(
        map['defaultAddonsToRemoves'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      enabledClusterLogTypes: pulumi.decodeOptionalInput(
        map['enabledClusterLogTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      encryptionConfig: pulumi.decodeOptionalObjectInput(
        map['encryptionConfig'],
        ClusterEncryptionConfig.fromMap,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      forceUpdateVersion: pulumi.decodeOptionalInput(
        map['forceUpdateVersion'],
        pulumi.decodeBool,
      ),
      identities: pulumi.decodeOptionalInput(
        map['identities'],
        (value) => pulumi.decodeObjectList(value, ClusterIdentity.fromMap),
      ),
      kubeApiServerConfig: pulumi.decodeOptionalObjectInput(
        map['kubeApiServerConfig'],
        ClusterKubeApiServerConfig.fromMap,
      ),
      kubeControllerManagerConfig: pulumi.decodeOptionalObjectInput(
        map['kubeControllerManagerConfig'],
        ClusterKubeControllerManagerConfig.fromMap,
      ),
      kubeSchedulerConfig: pulumi.decodeOptionalObjectInput(
        map['kubeSchedulerConfig'],
        ClusterKubeSchedulerConfig.fromMap,
      ),
      kubernetesNetworkConfig: pulumi.decodeOptionalObjectInput(
        map['kubernetesNetworkConfig'],
        ClusterKubernetesNetworkConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outpostConfig: pulumi.decodeOptionalObjectInput(
        map['outpostConfig'],
        ClusterOutpostConfig.fromMap,
      ),
      platformVersion: pulumi.decodeOptionalInput(
        map['platformVersion'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      remoteNetworkConfig: pulumi.decodeOptionalObjectInput(
        map['remoteNetworkConfig'],
        ClusterRemoteNetworkConfig.fromMap,
      ),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      storageConfig: pulumi.decodeOptionalObjectInput(
        map['storageConfig'],
        ClusterStorageConfig.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      upgradePolicy: pulumi.decodeOptionalObjectInput(
        map['upgradePolicy'],
        ClusterUpgradePolicy.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        ClusterVpcConfig.fromMap,
      ),
      zonalShiftConfig: pulumi.decodeOptionalObjectInput(
        map['zonalShiftConfig'],
        ClusterZonalShiftConfig.fromMap,
      ),
    );
  }
}
