// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_gateway_network_config_dns_peering_config.dart';
import 'agent_gateway_network_config_egress.dart';

class const AgentGatewayNetworkConfig({
  /// DNS peering configuration for the AgentGateway. When set, the
  /// AgentGateway will resolve queries for the configured `domains` via
  /// Cloud DNS in the specified `targetNetwork`.
  /// Structure is documented below.
  final pulumi.Input<AgentGatewayNetworkConfigDnsPeeringConfig?>?
  dnsPeeringConfig,

  /// Optional PSC-Interface network attachment for connectivity to your
  /// private VPCs network.
  /// Structure is documented below.
  required final pulumi.Input<AgentGatewayNetworkConfigEgress> egress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsPeeringConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentGatewayNetworkConfigDnsPeeringConfig,
            Map<String, dynamic>
          >(dnsPeeringConfig, (value) => value.toMap()),
      'egress':
          pulumi.Input.mapInputValue<
            AgentGatewayNetworkConfigEgress,
            Map<String, dynamic>
          >(egress, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsPeeringConfig: pulumi.decodeOptionalObjectInput(
        map['dnsPeeringConfig'],
        AgentGatewayNetworkConfigDnsPeeringConfig.fromMap,
      ),
      egress: pulumi.decodeObjectInput(
        map['egress'],
        AgentGatewayNetworkConfigEgress.fromMap,
      ),
    );
  }
}
