// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_nat_rule_mapping.dart';

/// VirtualNetworkGatewayNatRule Resource.
class const VirtualNetworkGatewayNatRule({
  /// The private IP address external mapping for NAT.
  final pulumi.Input<List<VpnNatRuleMapping>?>? externalMappings,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The private IP address internal mapping for NAT.
  final pulumi.Input<List<VpnNatRuleMapping>?>? internalMappings,

  /// The IP Configuration ID this NAT rule applies to.
  final pulumi.Input<String?>? ipConfigurationId,

  /// The Source NAT direction of a VPN NAT.
  final pulumi.Input<dynamic>? mode,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The type of NAT rule for VPN NAT.
  final pulumi.Input<dynamic>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnNatRuleMapping>,
            List<Map<String, dynamic>>
          >(
            externalMappings,
            (value) =>
                pulumi.Input.encodeList<
                  VpnNatRuleMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'internalMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnNatRuleMapping>,
            List<Map<String, dynamic>>
          >(
            internalMappings,
            (value) =>
                pulumi.Input.encodeList<
                  VpnNatRuleMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipConfigurationId': ?ipConfigurationId,
      'mode': ?mode,
      'name': ?name,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalMappings: pulumi.decodeOptionalInput(
        map['externalMappings'],
        (value) => pulumi.decodeObjectList(value, VpnNatRuleMapping.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      internalMappings: pulumi.decodeOptionalInput(
        map['internalMappings'],
        (value) => pulumi.decodeObjectList(value, VpnNatRuleMapping.fromMap),
      ),
      ipConfigurationId: pulumi.decodeOptionalInput(
        map['ipConfigurationId'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], (value) => value),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
