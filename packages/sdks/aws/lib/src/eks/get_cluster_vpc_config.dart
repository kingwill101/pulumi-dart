// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterVpcConfig({
  /// The cluster security group that was created by Amazon EKS for the cluster.
  required final pulumi.Input<String> clusterSecurityGroupId,

  /// The egress mode for the EKS control plane. Possible values are `AWS_MANAGED` and `CUSTOMER_ROUTED`.
  required final pulumi.Input<String> controlPlaneEgressMode,

  /// Indicates whether or not the Amazon EKS private API server endpoint is enabled.
  required final pulumi.Input<bool> endpointPrivateAccess,

  /// Indicates whether or not the Amazon EKS public API server endpoint is enabled.
  required final pulumi.Input<bool> endpointPublicAccess,

  /// List of CIDR blocks. Indicates which CIDR blocks can access the Amazon EKS public API server endpoint.
  required final pulumi.Input<List<String>> publicAccessCidrs,

  /// List of security group IDs
  required final pulumi.Input<List<String>> securityGroupIds,

  /// List of subnet IDs
  required final pulumi.Input<List<String>> subnetIds,

  /// The VPC associated with your cluster.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterSecurityGroupId': clusterSecurityGroupId,
      'controlPlaneEgressMode': controlPlaneEgressMode,
      'endpointPrivateAccess': endpointPrivateAccess,
      'endpointPublicAccess': endpointPublicAccess,
      'publicAccessCidrs': publicAccessCidrs,
      'securityGroupIds': securityGroupIds,
      'subnetIds': subnetIds,
      'vpcId': vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterSecurityGroupId: pulumi.decodeInput(
        map['clusterSecurityGroupId'],
        pulumi.decodeString,
      ),
      controlPlaneEgressMode: pulumi.decodeInput(
        map['controlPlaneEgressMode'],
        pulumi.decodeString,
      ),
      endpointPrivateAccess: pulumi.decodeInput(
        map['endpointPrivateAccess'],
        pulumi.decodeBool,
      ),
      endpointPublicAccess: pulumi.decodeInput(
        map['endpointPublicAccess'],
        pulumi.decodeBool,
      ),
      publicAccessCidrs: pulumi.decodeInput(
        map['publicAccessCidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securityGroupIds: pulumi.decodeInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetIds: pulumi.decodeInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
