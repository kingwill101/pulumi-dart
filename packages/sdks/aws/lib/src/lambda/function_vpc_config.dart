// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionVpcConfig({
  /// Whether to allow outbound IPv6 traffic on VPC functions connected to dual-stack subnets. Default: `false`.
  final pulumi.Input<bool?>? ipv6AllowedForDualStack,

  /// List of security group IDs associated with the Lambda function.
  required final pulumi.Input<List<String>> securityGroupIds,

  /// List of subnet IDs associated with the Lambda function.
  required final pulumi.Input<List<String>> subnetIds,

  /// ID of the VPC.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipv6AllowedForDualStack': ?ipv6AllowedForDualStack,
      'securityGroupIds': securityGroupIds,
      'subnetIds': subnetIds,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv6AllowedForDualStack: pulumi.decodeOptionalInput(
        map['ipv6AllowedForDualStack'],
        pulumi.decodeBool,
      ),
      securityGroupIds: pulumi.decodeInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetIds: pulumi.decodeInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
