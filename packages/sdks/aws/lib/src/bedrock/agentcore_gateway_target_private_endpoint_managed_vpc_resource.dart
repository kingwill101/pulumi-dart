// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreGatewayTargetPrivateEndpointManagedVpcResource({
  /// IP address type for the resource configuration endpoint. Valid values: `IPV4`, `IPV6`.
  required final pulumi.Input<String> endpointIpAddressType,

  /// Intermediate domain (e.g. a VPCE or ALB DNS name) to use instead of the actual target domain. Useful when the MCP server uses a private TLS certificate — place an ALB with a public ACM cert in front and set this to the ALB DNS name.
  final pulumi.Input<String?>? routingDomain,

  /// Set of security group IDs (up to 5) to associate with the Lattice resource gateway. Defaults to the VPC default security group.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// Set of subnet IDs inside the VPC where Lattice ENIs are placed.
  required final pulumi.Input<List<String>> subnetIds,

  /// Map of tags to apply to the managed Lattice resource gateway.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ID of the VPC that contains the private resource.
  required final pulumi.Input<String> vpcIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointIpAddressType': endpointIpAddressType,
      'routingDomain': ?routingDomain,
      'securityGroupIds': ?securityGroupIds,
      'subnetIds': subnetIds,
      'tags': ?tags,
      'vpcIdentifier': vpcIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointIpAddressType: pulumi.decodeInput(
        map['endpointIpAddressType'],
        pulumi.decodeString,
      ),
      routingDomain: pulumi.decodeOptionalInput(
        map['routingDomain'],
        pulumi.decodeString,
      ),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetIds: pulumi.decodeInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcIdentifier: pulumi.decodeInput(
        map['vpcIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
