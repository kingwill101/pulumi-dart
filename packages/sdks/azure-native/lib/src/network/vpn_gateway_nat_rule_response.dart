// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';
import 'vpn_nat_rule_mapping_response.dart';

/// VpnGatewayNatRule Resource.
class const VpnGatewayNatRuleResponse({
  /// List of egress VpnSiteLinkConnections.
  required final pulumi.Input<List<SubResourceResponse>>
  egressVpnSiteLinkConnections,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// The private IP address external mapping for NAT.
  final pulumi.Input<List<VpnNatRuleMappingResponse>?>? externalMappings,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// List of ingress VpnSiteLinkConnections.
  required final pulumi.Input<List<SubResourceResponse>>
  ingressVpnSiteLinkConnections,

  /// The private IP address internal mapping for NAT.
  final pulumi.Input<List<VpnNatRuleMappingResponse>?>? internalMappings,

  /// The IP Configuration ID this NAT rule applies to.
  final pulumi.Input<String?>? ipConfigurationId,

  /// The Source NAT direction of a VPN NAT.
  final pulumi.Input<String?>? mode,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The provisioning state of the NAT Rule resource.
  required final pulumi.Input<String> provisioningState,

  /// Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressVpnSiteLinkConnections':
          pulumi.Input.mapInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            egressVpnSiteLinkConnections,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'etag': etag,
      'externalMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnNatRuleMappingResponse>,
            List<Map<String, dynamic>>
          >(
            externalMappings,
            (value) =>
                pulumi.Input.encodeList<
                  VpnNatRuleMappingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'ingressVpnSiteLinkConnections':
          pulumi.Input.mapInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            ingressVpnSiteLinkConnections,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'internalMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnNatRuleMappingResponse>,
            List<Map<String, dynamic>>
          >(
            internalMappings,
            (value) =>
                pulumi.Input.encodeList<
                  VpnNatRuleMappingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipConfigurationId': ?ipConfigurationId,
      'mode': ?mode,
      'name': ?name,
      'provisioningState': provisioningState,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressVpnSiteLinkConnections: pulumi.decodeInput(
        map['egressVpnSiteLinkConnections'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      externalMappings: pulumi.decodeOptionalInput(
        map['externalMappings'],
        (value) =>
            pulumi.decodeObjectList(value, VpnNatRuleMappingResponse.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ingressVpnSiteLinkConnections: pulumi.decodeInput(
        map['ingressVpnSiteLinkConnections'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      internalMappings: pulumi.decodeOptionalInput(
        map['internalMappings'],
        (value) =>
            pulumi.decodeObjectList(value, VpnNatRuleMappingResponse.fromMap),
      ),
      ipConfigurationId: pulumi.decodeOptionalInput(
        map['ipConfigurationId'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
