// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreAgentRuntimeAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointManagedVpcResource({
  /// IP address type for the endpoint. Valid values are `IPV4` and `IPV6`.
  required final pulumi.Input<String> endpointIpAddressType,

  /// Routing domain for the endpoint.
  final pulumi.Input<String?>? routingDomain,

  /// IDs of the security groups for the endpoint.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// IDs of the subnets for the endpoint.
  required final pulumi.Input<List<String>> subnetIds,

  /// Tags to assign to the managed VPC resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Identifier of the VPC for the endpoint.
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
