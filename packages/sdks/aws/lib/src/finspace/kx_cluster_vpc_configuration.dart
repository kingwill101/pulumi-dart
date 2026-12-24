// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KxClusterVpcConfiguration({
  /// IP address type for cluster network configuration parameters. The following type is available: IP_V4 - IP address version 4.
  required final pulumi.Input<String> ipAddressType,

  /// Unique identifier of the VPC security group applied to the VPC endpoint ENI for the cluster.
  required final pulumi.Input<List<String>> securityGroupIds,

  /// Identifier of the subnet that the Privatelink VPC endpoint uses to connect to the cluster.
  required final pulumi.Input<List<String>> subnetIds,

  /// Identifier of the VPC endpoint.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddressType': ipAddressType,
      'securityGroupIds': securityGroupIds,
      'subnetIds': subnetIds,
      'vpcId': vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddressType: pulumi.decodeInput(
        map['ipAddressType'],
        pulumi.decodeString,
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
