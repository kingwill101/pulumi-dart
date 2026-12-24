// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_nat_rule_mapping_response.dart';

/// Result data returned by getVirtualNetworkGatewayNatRule.
class const GetVirtualNetworkGatewayNatRuleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// The private IP address external mapping for NAT.
  final List<VpnNatRuleMappingResponse>? externalMappings,

  /// Resource ID.
  final String? id,

  /// The private IP address internal mapping for NAT.
  final List<VpnNatRuleMappingResponse>? internalMappings,

  /// The IP Configuration ID this NAT rule applies to.
  final String? ipConfigurationId,

  /// The Source NAT direction of a VPN NAT.
  final String? mode,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final String? name,

  /// The provisioning state of the NAT Rule resource.
  final String? provisioningState,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'externalMappings': ?switch (externalMappings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VpnNatRuleMappingResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'internalMappings': ?switch (internalMappings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VpnNatRuleMappingResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ipConfigurationId': ?ipConfigurationId,
      'mode': ?mode,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      externalMappings: pulumi.decodeOptional(
        map['externalMappings'],
        (value) =>
            pulumi.decodeObjectList(value, VpnNatRuleMappingResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      internalMappings: pulumi.decodeOptional(
        map['internalMappings'],
        (value) =>
            pulumi.decodeObjectList(value, VpnNatRuleMappingResponse.fromMap),
      ),
      ipConfigurationId: pulumi.decodeOptional(
        map['ipConfigurationId'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
