// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nat_rule_port_mapping_response.dart';
import 'sub_resource_response.dart';

/// Load balancer backend addresses.
class const LoadBalancerBackendAddressResponse({
  /// A list of administrative states which once set can override health probe so that Load Balancer will always forward new connections to backend, or deny new connections and reset existing connections.
  final pulumi.Input<String?>? adminState,

  /// Collection of inbound NAT rule port mappings.
  required final pulumi.Input<List<NatRulePortMappingResponse>>
  inboundNatRulesPortMapping,

  /// IP Address belonging to the referenced virtual network.
  final pulumi.Input<String?>? ipAddress,

  /// Reference to the frontend ip address configuration defined in regional loadbalancer.
  final pulumi.Input<SubResourceResponse?>? loadBalancerFrontendIPConfiguration,

  /// Name of the backend address.
  final pulumi.Input<String?>? name,

  /// Reference to IP address defined in network interfaces.
  required final pulumi.Input<SubResourceResponse>
  networkInterfaceIPConfiguration,

  /// Reference to an existing subnet.
  final pulumi.Input<SubResourceResponse?>? subnet,

  /// Reference to an existing virtual network.
  final pulumi.Input<SubResourceResponse?>? virtualNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminState': ?adminState,
      'inboundNatRulesPortMapping':
          pulumi.Input.mapInputValue<
            List<NatRulePortMappingResponse>,
            List<Map<String, dynamic>>
          >(
            inboundNatRulesPortMapping,
            (value) =>
                pulumi.Input.encodeList<
                  NatRulePortMappingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipAddress': ?ipAddress,
      'loadBalancerFrontendIPConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(loadBalancerFrontendIPConfiguration, (value) => value.toMap()),
      'name': ?name,
      'networkInterfaceIPConfiguration':
          pulumi.Input.mapInputValue<SubResourceResponse, Map<String, dynamic>>(
            networkInterfaceIPConfiguration,
            (value) => value.toMap(),
          ),
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
      'virtualNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(virtualNetwork, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminState: pulumi.decodeOptionalInput(
        map['adminState'],
        pulumi.decodeString,
      ),
      inboundNatRulesPortMapping: pulumi.decodeInput(
        map['inboundNatRulesPortMapping'],
        (value) =>
            pulumi.decodeObjectList(value, NatRulePortMappingResponse.fromMap),
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      loadBalancerFrontendIPConfiguration: pulumi.decodeOptionalObjectInput(
        map['loadBalancerFrontendIPConfiguration'],
        SubResourceResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkInterfaceIPConfiguration: pulumi.decodeObjectInput(
        map['networkInterfaceIPConfiguration'],
        SubResourceResponse.fromMap,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        SubResourceResponse.fromMap,
      ),
      virtualNetwork: pulumi.decodeOptionalObjectInput(
        map['virtualNetwork'],
        SubResourceResponse.fromMap,
      ),
    );
  }
}
