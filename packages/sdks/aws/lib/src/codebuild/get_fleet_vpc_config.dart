// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFleetVpcConfig({
  /// A list of one or more security groups IDs in your Amazon VPC.
  required final pulumi.Input<List<String>> securityGroupIds,

  /// A list of one or more subnet IDs in your Amazon VPC.
  required final pulumi.Input<List<String>> subnets,

  /// The ID of the Amazon VPC.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'securityGroupIds': securityGroupIds,
      'subnets': subnets,
      'vpcId': vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      securityGroupIds: pulumi.decodeInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnets: pulumi.decodeInput(
        map['subnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
