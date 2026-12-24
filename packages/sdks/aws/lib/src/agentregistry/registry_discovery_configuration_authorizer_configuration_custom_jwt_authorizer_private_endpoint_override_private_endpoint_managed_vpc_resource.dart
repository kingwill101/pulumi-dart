// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpointManagedVpcResource({
  /// IP address type used by the private endpoint, either `IPV4` or `IPV6`.
  required final pulumi.Input<String> endpointIpAddressType,

  /// Routing domain used to resolve traffic through the private endpoint.
  final pulumi.Input<String?>? routingDomain,

  /// IDs of the security groups associated with the private endpoint network interfaces.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// IDs of the subnets in which the private endpoint network interfaces are placed.
  required final pulumi.Input<List<String>> subnetIds,

  /// Tags applied to the service-managed VPC resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ID of the VPC in which the private endpoint is provisioned.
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
