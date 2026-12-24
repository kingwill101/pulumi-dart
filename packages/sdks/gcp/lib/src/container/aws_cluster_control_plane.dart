// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_cluster_control_plane_aws_services_authentication.dart';
import 'aws_cluster_control_plane_config_encryption.dart';
import 'aws_cluster_control_plane_database_encryption.dart';
import 'aws_cluster_control_plane_instance_placement.dart';
import 'aws_cluster_control_plane_main_volume.dart';
import 'aws_cluster_control_plane_proxy_config.dart';
import 'aws_cluster_control_plane_root_volume.dart';
import 'aws_cluster_control_plane_ssh_config.dart';

class const AwsClusterControlPlane({
  /// Authentication configuration for management of AWS resources.
  required final pulumi.Input<AwsClusterControlPlaneAwsServicesAuthentication>
  awsServicesAuthentication,

  /// The ARN of the AWS KMS key used to encrypt cluster configuration.
  required final pulumi.Input<AwsClusterControlPlaneConfigEncryption>
  configEncryption,

  /// The ARN of the AWS KMS key used to encrypt cluster secrets.
  required final pulumi.Input<AwsClusterControlPlaneDatabaseEncryption>
  databaseEncryption,

  /// The name of the AWS IAM instance pofile to assign to each control plane replica.
  required final pulumi.Input<String> iamInstanceProfile,

  /// Details of placement information for an instance.
  final pulumi.Input<AwsClusterControlPlaneInstancePlacement?>?
  instancePlacement,

  /// Optional. The AWS instance type. When unspecified, it defaults to `m5.large`.
  final pulumi.Input<String?>? instanceType,

  /// Optional. Configuration related to the main volume provisioned for each control plane replica. The main volume is in charge of storing all of the cluster's etcd state. Volumes will be provisioned in the availability zone associated with the corresponding subnet. When unspecified, it defaults to 8 GiB with the GP2 volume type.
  final pulumi.Input<AwsClusterControlPlaneMainVolume?>? mainVolume,

  /// Proxy configuration for outbound HTTP(S) traffic.
  final pulumi.Input<AwsClusterControlPlaneProxyConfig?>? proxyConfig,

  /// Optional. Configuration related to the root volume provisioned for each control plane replica. Volumes will be provisioned in the availability zone associated with the corresponding subnet. When unspecified, it defaults to 32 GiB with the GP2 volume type.
  final pulumi.Input<AwsClusterControlPlaneRootVolume?>? rootVolume,

  /// Optional. The IDs of additional security groups to add to control plane replicas. The Anthos Multi-Cloud API will automatically create and manage security groups with the minimum rules needed for a functioning cluster.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// Optional. SSH configuration for how to access the underlying control plane machines.
  final pulumi.Input<AwsClusterControlPlaneSshConfig?>? sshConfig,

  /// The list of subnets where control plane replicas will run. A replica will be provisioned on each subnet and up to three values can be provided. Each subnet must be in a different AWS Availability Zone (AZ).
  required final pulumi.Input<List<String>> subnetIds,

  /// Optional. A set of AWS resource tags to propagate to all underlying managed AWS resources. Specify at most 50 pairs containing alphanumerics, spaces, and symbols (.+-=_:@/). Keys can be up to 127 Unicode characters. Values can be up to 255 Unicode characters.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Kubernetes version to run on control plane replicas (e.g. `1.19.10-gke.1000`). You can list all supported versions on a given Google Cloud region by calling .
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsServicesAuthentication':
          pulumi.Input.mapInputValue<
            AwsClusterControlPlaneAwsServicesAuthentication,
            Map<String, dynamic>
          >(awsServicesAuthentication, (value) => value.toMap()),
      'configEncryption':
          pulumi.Input.mapInputValue<
            AwsClusterControlPlaneConfigEncryption,
            Map<String, dynamic>
          >(configEncryption, (value) => value.toMap()),
      'databaseEncryption':
          pulumi.Input.mapInputValue<
            AwsClusterControlPlaneDatabaseEncryption,
            Map<String, dynamic>
          >(databaseEncryption, (value) => value.toMap()),
      'iamInstanceProfile': iamInstanceProfile,
      'instancePlacement':
          ?pulumi.Input.mapOptionalInputValue<
            AwsClusterControlPlaneInstancePlacement,
            Map<String, dynamic>
          >(instancePlacement, (value) => value.toMap()),
      'instanceType': ?instanceType,
      'mainVolume':
          ?pulumi.Input.mapOptionalInputValue<
            AwsClusterControlPlaneMainVolume,
            Map<String, dynamic>
          >(mainVolume, (value) => value.toMap()),
      'proxyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AwsClusterControlPlaneProxyConfig,
            Map<String, dynamic>
          >(proxyConfig, (value) => value.toMap()),
      'rootVolume':
          ?pulumi.Input.mapOptionalInputValue<
            AwsClusterControlPlaneRootVolume,
            Map<String, dynamic>
          >(rootVolume, (value) => value.toMap()),
      'securityGroupIds': ?securityGroupIds,
      'sshConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AwsClusterControlPlaneSshConfig,
            Map<String, dynamic>
          >(sshConfig, (value) => value.toMap()),
      'subnetIds': subnetIds,
      'tags': ?tags,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsServicesAuthentication: pulumi.decodeObjectInput(
        map['awsServicesAuthentication'],
        AwsClusterControlPlaneAwsServicesAuthentication.fromMap,
      ),
      configEncryption: pulumi.decodeObjectInput(
        map['configEncryption'],
        AwsClusterControlPlaneConfigEncryption.fromMap,
      ),
      databaseEncryption: pulumi.decodeObjectInput(
        map['databaseEncryption'],
        AwsClusterControlPlaneDatabaseEncryption.fromMap,
      ),
      iamInstanceProfile: pulumi.decodeInput(
        map['iamInstanceProfile'],
        pulumi.decodeString,
      ),
      instancePlacement: pulumi.decodeOptionalObjectInput(
        map['instancePlacement'],
        AwsClusterControlPlaneInstancePlacement.fromMap,
      ),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      mainVolume: pulumi.decodeOptionalObjectInput(
        map['mainVolume'],
        AwsClusterControlPlaneMainVolume.fromMap,
      ),
      proxyConfig: pulumi.decodeOptionalObjectInput(
        map['proxyConfig'],
        AwsClusterControlPlaneProxyConfig.fromMap,
      ),
      rootVolume: pulumi.decodeOptionalObjectInput(
        map['rootVolume'],
        AwsClusterControlPlaneRootVolume.fromMap,
      ),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sshConfig: pulumi.decodeOptionalObjectInput(
        map['sshConfig'],
        AwsClusterControlPlaneSshConfig.fromMap,
      ),
      subnetIds: pulumi.decodeInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
