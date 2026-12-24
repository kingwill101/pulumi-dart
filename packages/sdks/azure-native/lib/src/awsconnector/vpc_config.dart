// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of VpcConfig
class const VpcConfig({
  /// Allows outbound IPv6 traffic on VPC functions that are connected to dual-stack subnets.
  final pulumi.Input<bool?>? ipv6AllowedForDualStack,

  /// A list of VPC security group IDs.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// A list of VPC subnet IDs.
  final pulumi.Input<List<String>?>? subnetIds,

  /// &lt;p&gt;A list of one or more subnet IDs in your Amazon VPC.&lt;/p&gt;
  final pulumi.Input<List<String>?>? subnets,

  /// &lt;p&gt;The ID of the Amazon VPC.&lt;/p&gt;
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipv6AllowedForDualStack': ?ipv6AllowedForDualStack,
      'securityGroupIds': ?securityGroupIds,
      'subnetIds': ?subnetIds,
      'subnets': ?subnets,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv6AllowedForDualStack: pulumi.decodeOptionalInput(
        map['ipv6AllowedForDualStack'],
        pulumi.decodeBool,
      ),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnets: pulumi.decodeOptionalInput(
        map['subnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
