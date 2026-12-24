// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_gateway_nat_rule_external_mapping.dart';
import 'virtual_network_gateway_nat_rule_internal_mapping.dart';

/// {@template pulumi_network_virtual_network_gateway_nat_rule_virtual_network_gateway_nat_rule_args_doc}
/// The set of arguments for VirtualNetworkGatewayNatRule.
/// {@endtemplate}
/// {@macro pulumi_network_virtual_network_gateway_nat_rule_virtual_network_gateway_nat_rule_args_doc}
class const VirtualNetworkGatewayNatRuleArgs({
  /// One or more `externalMapping` blocks as documented below.
  required final pulumi.Input<List<VirtualNetworkGatewayNatRuleExternalMapping>>
  externalMappings,

  /// One or more `internalMapping` blocks as documented below.
  required final pulumi.Input<List<VirtualNetworkGatewayNatRuleInternalMapping>>
  internalMappings,

  /// The ID of the IP Configuration this Virtual Network Gateway Nat Rule applies to.
  final pulumi.Input<String?>? ipConfigurationId,

  /// The source Nat direction of the Virtual Network Gateway Nat. Possible values are `EgressSnat` and `IngressSnat`. Defaults to `EgressSnat`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? mode,

  /// The name which should be used for this Virtual Network Gateway Nat Rule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The Name of the Resource Group in which this Virtual Network Gateway Nat Rule should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The type of the Virtual Network Gateway Nat Rule. Possible values are `Dynamic` and `Static`. Defaults to `Static`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? type,

  /// The ID of the Virtual Network Gateway that this Virtual Network Gateway Nat Rule belongs to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> virtualNetworkGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalMappings':
          pulumi.Input.mapInputValue<
            List<VirtualNetworkGatewayNatRuleExternalMapping>,
            List<Map<String, dynamic>>
          >(
            externalMappings,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkGatewayNatRuleExternalMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'internalMappings':
          pulumi.Input.mapInputValue<
            List<VirtualNetworkGatewayNatRuleInternalMapping>,
            List<Map<String, dynamic>>
          >(
            internalMappings,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkGatewayNatRuleInternalMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipConfigurationId': ?ipConfigurationId,
      'mode': ?mode,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'type': ?type,
      'virtualNetworkGatewayId': virtualNetworkGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalMappings: pulumi.decodeInput(
        map['externalMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkGatewayNatRuleExternalMapping.fromMap,
        ),
      ),
      internalMappings: pulumi.decodeInput(
        map['internalMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkGatewayNatRuleInternalMapping.fromMap,
        ),
      ),
      ipConfigurationId: pulumi.decodeOptionalInput(
        map['ipConfigurationId'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      virtualNetworkGatewayId: pulumi.decodeInput(
        map['virtualNetworkGatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
