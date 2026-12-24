// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_backend_address_pool_backend_address_inbound_nat_rule_port_mapping.dart';

class const GetBackendAddressPoolBackendAddress({
  /// A list of `inboundNatRulePortMapping` block as defined below.
  required final pulumi.Input<
    List<GetBackendAddressPoolBackendAddressInboundNatRulePortMapping>
  >
  inboundNatRulePortMappings,

  /// The Static IP address for this Load Balancer within the Virtual Network.
  required final pulumi.Input<String> ipAddress,

  /// Specifies the name of the Backend Address Pool.
  required final pulumi.Input<String> name,

  /// The ID of the Virtual Network where the Backend Address of the Load Balancer exists.
  required final pulumi.Input<String> virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inboundNatRulePortMappings':
          pulumi.Input.mapInputValue<
            List<GetBackendAddressPoolBackendAddressInboundNatRulePortMapping>,
            List<Map<String, dynamic>>
          >(
            inboundNatRulePortMappings,
            (value) =>
                pulumi.Input.encodeList<
                  GetBackendAddressPoolBackendAddressInboundNatRulePortMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipAddress': ipAddress,
      'name': name,
      'virtualNetworkId': virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inboundNatRulePortMappings: pulumi.decodeInput(
        map['inboundNatRulePortMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackendAddressPoolBackendAddressInboundNatRulePortMapping.fromMap,
        ),
      ),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      virtualNetworkId: pulumi.decodeInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
