// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEnvironment.
class const GetEnvironmentResult({
  /// The ID of the Custom Domain Verification for this Container App Environment.
  final String? customDomainVerificationId,

  /// The default publicly resolvable name of this Container App Environment. This is generated at creation time to be globally unique.
  final String? defaultDomain,

  /// The network addressing in which the Container Apps in this Container App Environment will reside in CIDR notation.
  final String? dockerBridgeCidr,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The ID of the Subnet in use by the Container Apps Control Plane.
  final String? infrastructureSubnetId,

  /// Does the Container App Environment operate in Internal Load Balancing Mode?
  final bool? internalLoadBalancerEnabled,

  /// The Azure Location where this Container App Environment exists.
  final String? location,

  /// The name of the Log Analytics Workspace this Container Apps Managed Environment is linked to.
  final String? logAnalyticsWorkspaceName,
  final String? name,

  /// The IP range, in CIDR notation, that is reserved for environment infrastructure IP addresses.
  final String? platformReservedCidr,

  /// The IP address from the IP range defined by `platformReservedCidr` that is reserved for the internal DNS server.
  final String? platformReservedDnsIpAddress,

  /// The public network access setting for this Container App Environment.
  final String? publicNetworkAccess,
  final String? resourceGroupName,

  /// The Static IP address of the Environment.
  final String? staticIpAddress,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customDomainVerificationId': ?customDomainVerificationId,
      'defaultDomain': ?defaultDomain,
      'dockerBridgeCidr': ?dockerBridgeCidr,
      'id': ?id,
      'infrastructureSubnetId': ?infrastructureSubnetId,
      'internalLoadBalancerEnabled': ?internalLoadBalancerEnabled,
      'location': ?location,
      'logAnalyticsWorkspaceName': ?logAnalyticsWorkspaceName,
      'name': ?name,
      'platformReservedCidr': ?platformReservedCidr,
      'platformReservedDnsIpAddress': ?platformReservedDnsIpAddress,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': ?resourceGroupName,
      'staticIpAddress': ?staticIpAddress,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customDomainVerificationId: pulumi.decodeOptional(
        map['customDomainVerificationId'],
        pulumi.decodeString,
      ),
      defaultDomain: pulumi.decodeOptional(
        map['defaultDomain'],
        pulumi.decodeString,
      ),
      dockerBridgeCidr: pulumi.decodeOptional(
        map['dockerBridgeCidr'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      infrastructureSubnetId: pulumi.decodeOptional(
        map['infrastructureSubnetId'],
        pulumi.decodeString,
      ),
      internalLoadBalancerEnabled: pulumi.decodeOptional(
        map['internalLoadBalancerEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      logAnalyticsWorkspaceName: pulumi.decodeOptional(
        map['logAnalyticsWorkspaceName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      platformReservedCidr: pulumi.decodeOptional(
        map['platformReservedCidr'],
        pulumi.decodeString,
      ),
      platformReservedDnsIpAddress: pulumi.decodeOptional(
        map['platformReservedDnsIpAddress'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      staticIpAddress: pulumi.decodeOptional(
        map['staticIpAddress'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
