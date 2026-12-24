// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_nat_rule_mapping.dart';

/// {@template pulumi_network_nat_rule_args_doc}
/// The set of arguments for NatRule.
/// {@endtemplate}
/// {@macro pulumi_network_nat_rule_args_doc}
class const NatRuleArgs({
  /// The private IP address external mapping for NAT.
  final pulumi.Input<List<VpnNatRuleMapping>?>? externalMappings,

  /// The name of the gateway.
  required final pulumi.Input<String> gatewayName,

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

  /// The name of the nat rule.
  final pulumi.Input<String?>? natRuleName,

  /// The resource group name of the VpnGateway.
  required final pulumi.Input<String> resourceGroupName,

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
      'gatewayName': gatewayName,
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
      'natRuleName': ?natRuleName,
      'resourceGroupName': resourceGroupName,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalMappings: pulumi.decodeOptionalInput(
        map['externalMappings'],
        (value) => pulumi.decodeObjectList(value, VpnNatRuleMapping.fromMap),
      ),
      gatewayName: pulumi.decodeInput(map['gatewayName'], pulumi.decodeString),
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
      natRuleName: pulumi.decodeOptionalInput(
        map['natRuleName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
