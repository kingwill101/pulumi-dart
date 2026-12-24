// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CanaryVpcConfig({
  /// If `true`, allow outbound IPv6 traffic on VPC canaries that are connected to dual-stack subnets. The default is `false`.
  final pulumi.Input<bool?>? ipv6AllowedForDualStack,

  /// IDs of the security groups for this canary.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// IDs of the subnets where this canary is to run.
  final pulumi.Input<List<String>?>? subnetIds,

  /// ID of the VPC where this canary is to run.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipv6AllowedForDualStack': ?ipv6AllowedForDualStack,
      'securityGroupIds': ?securityGroupIds,
      'subnetIds': ?subnetIds,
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
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
