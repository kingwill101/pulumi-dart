// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pool_network_configuration_endpoint_configuration_network_security_group_rule.dart';

class const GetPoolNetworkConfigurationEndpointConfiguration({
  /// The port number on the compute node.
  required final pulumi.Input<int> backendPort,

  /// The range of external ports that are used to provide inbound access to the backendPort on the individual compute nodes in the format of `1000-1100`.
  required final pulumi.Input<String> frontendPortRange,

  /// The name of the Batch pool.
  required final pulumi.Input<String> name,

  /// The list of network security group rules that are applied to the endpoint.
  required final pulumi.Input<
    List<
      GetPoolNetworkConfigurationEndpointConfigurationNetworkSecurityGroupRule
    >
  >
  networkSecurityGroupRules,

  /// The protocol of the endpoint.
  required final pulumi.Input<String> protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendPort': backendPort,
      'frontendPortRange': frontendPortRange,
      'name': name,
      'networkSecurityGroupRules':
          pulumi.Input.mapInputValue<
            List<
              GetPoolNetworkConfigurationEndpointConfigurationNetworkSecurityGroupRule
            >,
            List<Map<String, dynamic>>
          >(
            networkSecurityGroupRules,
            (value) =>
                pulumi.Input.encodeList<
                  GetPoolNetworkConfigurationEndpointConfigurationNetworkSecurityGroupRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protocol': protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendPort: pulumi.decodeInput(map['backendPort'], pulumi.decodeInt),
      frontendPortRange: pulumi.decodeInput(
        map['frontendPortRange'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkSecurityGroupRules: pulumi.decodeInput(
        map['networkSecurityGroupRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPoolNetworkConfigurationEndpointConfigurationNetworkSecurityGroupRule
              .fromMap,
        ),
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
    );
  }
}
