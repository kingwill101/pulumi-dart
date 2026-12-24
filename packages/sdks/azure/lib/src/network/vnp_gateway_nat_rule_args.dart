// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vnp_gateway_nat_rule_external_mapping.dart';
import 'vnp_gateway_nat_rule_internal_mapping.dart';

/// {@template pulumi_network_vnp_gateway_nat_rule_vnp_gateway_nat_rule_args_doc}
/// The set of arguments for VnpGatewayNatRule.
/// {@endtemplate}
/// {@macro pulumi_network_vnp_gateway_nat_rule_vnp_gateway_nat_rule_args_doc}
class const VnpGatewayNatRuleArgs({
  /// One of more `externalMapping` blocks as defined below.
  final pulumi.Input<List<VnpGatewayNatRuleExternalMapping>?>? externalMappings,

  /// One of more `internalMapping` blocks as defined below.
  final pulumi.Input<List<VnpGatewayNatRuleInternalMapping>?>? internalMappings,

  /// The ID of the IP Configuration this VPN Gateway NAT Rule applies to. Possible values are `Instance0` and `Instance1`.
  final pulumi.Input<String?>? ipConfigurationId,

  /// The source NAT direction of the VPN NAT. Possible values are `EgressSnat` and `IngressSnat`. Defaults to `EgressSnat`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? mode,

  /// The name which should be used for this VPN Gateway NAT Rule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The type of the VPN Gateway NAT Rule. Possible values are `Dynamic` and `Static`. Defaults to `Static`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? type,

  /// The ID of the VPN Gateway that this VPN Gateway NAT Rule belongs to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> vpnGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<VnpGatewayNatRuleExternalMapping>,
            List<Map<String, dynamic>>
          >(
            externalMappings,
            (value) =>
                pulumi.Input.encodeList<
                  VnpGatewayNatRuleExternalMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'internalMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<VnpGatewayNatRuleInternalMapping>,
            List<Map<String, dynamic>>
          >(
            internalMappings,
            (value) =>
                pulumi.Input.encodeList<
                  VnpGatewayNatRuleInternalMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipConfigurationId': ?ipConfigurationId,
      'mode': ?mode,
      'name': ?name,
      'type': ?type,
      'vpnGatewayId': vpnGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalMappings: pulumi.decodeOptionalInput(
        map['externalMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          VnpGatewayNatRuleExternalMapping.fromMap,
        ),
      ),
      internalMappings: pulumi.decodeOptionalInput(
        map['internalMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          VnpGatewayNatRuleInternalMapping.fromMap,
        ),
      ),
      ipConfigurationId: pulumi.decodeOptionalInput(
        map['ipConfigurationId'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      vpnGatewayId: pulumi.decodeInput(
        map['vpnGatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
