import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_entry.dart';
import 'cluster_node_group_options.dart';

import 'package:pulumi_aws/ec2.dart' as pulumi_aws_ec2;
import 'package:pulumi_aws/eks.dart' as pulumi_aws_eks;
import 'package:pulumi_aws/iam.dart' as pulumi_aws_iam;
import 'package:pulumi_kubernetes/core.dart' as pulumi_kubernetes_core;
import 'package:pulumi_kubernetes/storage_k8s_io.dart'
    as pulumi_kubernetes_storage_k8s_io;

/// Defines the core set of data associated with an EKS cluster, including the network in which it runs.
class const CoreData({
  /// The access entries added to the cluster.
  final pulumi.Input<List<AccessEntry>?>? accessEntries,
  final pulumi.Input<pulumi.ProviderResource?>? awsProvider,
  required final pulumi.Input<pulumi_aws_eks.Cluster> cluster,

  /// The IAM Role attached to the EKS Cluster
  required final pulumi.Input<pulumi_aws_iam.Role> clusterIamRole,
  final pulumi.Input<pulumi_aws_ec2.SecurityGroup?>? clusterSecurityGroup,
  final pulumi.Input<pulumi_kubernetes_core.ConfigMap?>? eksNodeAccess,
  final pulumi.Input<pulumi_aws_eks.ClusterEncryptionConfig?>? encryptionConfig,

  /// The EKS cluster's Kubernetes API server endpoint.
  required final pulumi.Input<String> endpoint,

  /// The Fargate profile used to manage which pods run on Fargate.
  final pulumi.Input<pulumi_aws_eks.FargateProfile?>? fargateProfile,

  /// The IAM instance roles for the cluster's nodes.
  required final pulumi.Input<List<pulumi_aws_iam.Role>> instanceRoles,

  /// The kubeconfig file for the cluster.
  final pulumi.Input<dynamic>? kubeconfig,

  /// The cluster's node group options.
  required final pulumi.Input<ClusterNodeGroupOptions> nodeGroupOptions,

  /// Tags attached to the security groups associated with the cluster's worker nodes.
  final pulumi.Input<Map<String, String>?>? nodeSecurityGroupTags,
  final pulumi.Input<pulumi_aws_iam.OpenIdConnectProvider?>? oidcProvider,

  /// List of subnet IDs for the private subnets.
  final pulumi.Input<List<String>?>? privateSubnetIds,
  required final pulumi.Input<pulumi.ProviderResource> provider,

  /// List of subnet IDs for the public subnets.
  final pulumi.Input<List<String>?>? publicSubnetIds,

  /// The storage class used for persistent storage by the cluster.
  final pulumi.Input<
    Map<String, pulumi_kubernetes_storage_k8s_io.StorageClass>?
  >?
  storageClasses,

  /// List of subnet IDs for the EKS cluster.
  required final pulumi.Input<List<String>> subnetIds,

  /// A map of tags assigned to the EKS cluster.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The VPC CNI for the cluster.
  final pulumi.Input<pulumi.CustomResource?>? vpcCni,

  /// ID of the cluster's VPC.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessEntries':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessEntry>,
            List<Map<String, dynamic>>
          >(
            accessEntries,
            (value) =>
                pulumi.Input.encodeList<AccessEntry, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'awsProvider': ?awsProvider,
      'cluster': cluster,
      'clusterIamRole': clusterIamRole,
      'clusterSecurityGroup': ?clusterSecurityGroup,
      'eksNodeAccess': ?eksNodeAccess,
      'encryptionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            pulumi_aws_eks.ClusterEncryptionConfig,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'endpoint': endpoint,
      'fargateProfile': ?fargateProfile,
      'instanceRoles': instanceRoles,
      'kubeconfig': ?kubeconfig,
      'nodeGroupOptions':
          pulumi.Input.mapInputValue<
            ClusterNodeGroupOptions,
            Map<String, dynamic>
          >(nodeGroupOptions, (value) => value.toMap()),
      'nodeSecurityGroupTags': ?nodeSecurityGroupTags,
      'oidcProvider': ?oidcProvider,
      'privateSubnetIds': ?privateSubnetIds,
      'provider': provider,
      'publicSubnetIds': ?publicSubnetIds,
      'storageClasses': ?storageClasses,
      'subnetIds': subnetIds,
      'tags': ?tags,
      'vpcCni': ?vpcCni,
      'vpcId': vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessEntries: pulumi.decodeOptionalInput(
        map['accessEntries'],
        (value) => pulumi.decodeObjectList(value, AccessEntry.fromMap),
      ),
      awsProvider: pulumi.decodeOptionalInput(
        map['awsProvider'],
        (value) => value as pulumi.ProviderResource,
      ),
      cluster: pulumi.decodeInput(
        map['cluster'],
        (value) => value as pulumi_aws_eks.Cluster,
      ),
      clusterIamRole: pulumi.decodeInput(
        map['clusterIamRole'],
        (value) => value as pulumi_aws_iam.Role,
      ),
      clusterSecurityGroup: pulumi.decodeOptionalInput(
        map['clusterSecurityGroup'],
        (value) => value as pulumi_aws_ec2.SecurityGroup,
      ),
      eksNodeAccess: pulumi.decodeOptionalInput(
        map['eksNodeAccess'],
        (value) => value as pulumi_kubernetes_core.ConfigMap,
      ),
      encryptionConfig: pulumi.decodeOptionalObjectInput(
        map['encryptionConfig'],
        pulumi_aws_eks.ClusterEncryptionConfig.fromMap,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      fargateProfile: pulumi.decodeOptionalInput(
        map['fargateProfile'],
        (value) => value as pulumi_aws_eks.FargateProfile,
      ),
      instanceRoles: pulumi.decodeInput(
        map['instanceRoles'],
        (value) =>
            pulumi.decodeList(value, (value) => value as pulumi_aws_iam.Role),
      ),
      kubeconfig: pulumi.decodeOptionalInput(
        map['kubeconfig'],
        (value) => value,
      ),
      nodeGroupOptions: pulumi.decodeObjectInput(
        map['nodeGroupOptions'],
        ClusterNodeGroupOptions.fromMap,
      ),
      nodeSecurityGroupTags: pulumi.decodeOptionalInput(
        map['nodeSecurityGroupTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      oidcProvider: pulumi.decodeOptionalInput(
        map['oidcProvider'],
        (value) => value as pulumi_aws_iam.OpenIdConnectProvider,
      ),
      privateSubnetIds: pulumi.decodeOptionalInput(
        map['privateSubnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provider: pulumi.decodeInput(
        map['provider'],
        (value) => value as pulumi.ProviderResource,
      ),
      publicSubnetIds: pulumi.decodeOptionalInput(
        map['publicSubnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storageClasses: pulumi.decodeOptionalInput(
        map['storageClasses'],
        (value) => pulumi.decodeMap(
          value,
          (value) => value as pulumi_kubernetes_storage_k8s_io.StorageClass,
        ),
      ),
      subnetIds: pulumi.decodeInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcCni: pulumi.decodeOptionalInput(
        map['vpcCni'],
        (value) => value as pulumi.CustomResource,
      ),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
