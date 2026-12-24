// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_lboutbound_rule_frontend_ip_configuration.dart';

/// Result data returned by getLBOutboundRule.
class const GetLBOutboundRuleResult({
  /// The number of outbound ports used for NAT.
  final int? allocatedOutboundPorts,

  /// The ID of the Backend Address Pool. Outbound traffic is randomly load balanced across IPs in the backend IPs.
  final String? backendAddressPoolId,
  final bool? enableTcpReset,

  /// A `frontendIpConfiguration` block as defined below.
  final List<GetLBOutboundRuleFrontendIpConfiguration>?
  frontendIpConfigurations,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The timeout for the TCP idle connection.
  final int? idleTimeoutInMinutes,
  final String? loadbalancerId,

  /// The name of the Frontend IP Configuration.
  final String? name,

  /// The transport protocol for the external endpoint.
  final String? protocol,

  /// Is the bidirectional TCP Reset on TCP flow idle timeout or unexpected connection termination enabled? This value is useful when the protocol is set to TCP.
  final bool? tcpResetEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedOutboundPorts': ?allocatedOutboundPorts,
      'backendAddressPoolId': ?backendAddressPoolId,
      'enableTcpReset': ?enableTcpReset,
      'frontendIpConfigurations': ?switch (frontendIpConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLBOutboundRuleFrontendIpConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'loadbalancerId': ?loadbalancerId,
      'name': ?name,
      'protocol': ?protocol,
      'tcpResetEnabled': ?tcpResetEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedOutboundPorts: pulumi.decodeOptional(
        map['allocatedOutboundPorts'],
        pulumi.decodeInt,
      ),
      backendAddressPoolId: pulumi.decodeOptional(
        map['backendAddressPoolId'],
        pulumi.decodeString,
      ),
      enableTcpReset: pulumi.decodeOptional(
        map['enableTcpReset'],
        pulumi.decodeBool,
      ),
      frontendIpConfigurations: pulumi.decodeOptional(
        map['frontendIpConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLBOutboundRuleFrontendIpConfiguration.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      idleTimeoutInMinutes: pulumi.decodeOptional(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      loadbalancerId: pulumi.decodeOptional(
        map['loadbalancerId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
      tcpResetEnabled: pulumi.decodeOptional(
        map['tcpResetEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
