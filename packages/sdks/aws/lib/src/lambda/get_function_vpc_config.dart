// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFunctionVpcConfig({
  /// Whether IPv6 is allowed for dual-stack VPC.
  required final pulumi.Input<bool> ipv6AllowedForDualStack,

  /// List of security group IDs associated with the Lambda function.
  required final pulumi.Input<List<String>> securityGroupIds,

  /// List of subnet IDs associated with the Lambda function.
  required final pulumi.Input<List<String>> subnetIds,

  /// ID of the VPC.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipv6AllowedForDualStack': ipv6AllowedForDualStack,
      'securityGroupIds': securityGroupIds,
      'subnetIds': subnetIds,
      'vpcId': vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv6AllowedForDualStack: pulumi.decodeInput(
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
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
