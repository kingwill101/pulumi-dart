// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkforceWorkforceVpcConfig({
  /// The VPC security group IDs. The security groups must be for the same VPC as specified in the subnet.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// The ID of the subnets in the VPC that you want to connect.
  final pulumi.Input<List<String>?>? subnets,

  /// The IDs for the VPC service endpoints of your VPC workforce.
  final pulumi.Input<String?>? vpcEndpointId,

  /// The ID of the VPC that the workforce uses for communication.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'securityGroupIds': ?securityGroupIds,
      'subnets': ?subnets,
      'vpcEndpointId': ?vpcEndpointId,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnets: pulumi.decodeOptionalInput(
        map['subnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcEndpointId: pulumi.decodeOptionalInput(
        map['vpcEndpointId'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
