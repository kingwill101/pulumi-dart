// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfigPrivateEndpointOverridePrivateEndpointManagedVpcResource({
  /// IP address type for the endpoint. Valid values: `IPV4`, `IPV6`.
  required final pulumi.Input<String> endpointIpAddressType,

  /// Routing domain for the managed VPC resource.
  final pulumi.Input<String?>? routingDomain,

  /// Set of up to 5 security group IDs for the managed VPC resource.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// Set of subnet IDs for the managed VPC resource.
  required final pulumi.Input<List<String>> subnetIds,

  /// Key-value map of tags for the managed VPC resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Identifier of the VPC.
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
