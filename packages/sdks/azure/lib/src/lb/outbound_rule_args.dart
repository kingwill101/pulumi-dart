// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'outbound_rule_frontend_ip_configuration.dart';

/// {@template pulumi_lb_outbound_rule_outbound_rule_args_doc}
/// The set of arguments for OutboundRule.
/// {@endtemplate}
/// {@macro pulumi_lb_outbound_rule_outbound_rule_args_doc}
class const OutboundRuleArgs({
  /// The number of outbound ports to be used for NAT. Defaults to `1024`.
  final pulumi.Input<int?>? allocatedOutboundPorts,

  /// The ID of the Backend Address Pool. Outbound traffic is randomly load balanced across IPs in the backend IPs.
  required final pulumi.Input<String> backendAddressPoolId,
  final pulumi.Input<bool?>? enableTcpReset,

  /// One or more `frontendIpConfiguration` blocks as defined below.
  final pulumi.Input<List<OutboundRuleFrontendIpConfiguration>?>?
  frontendIpConfigurations,

  /// The timeout for the TCP idle connection Defaults to `4`.
  final pulumi.Input<int?>? idleTimeoutInMinutes,

  /// The ID of the Load Balancer in which to create the Outbound Rule. Changing this forces a new resource to be created.
  required final pulumi.Input<String> loadbalancerId,

  /// Specifies the name of the Outbound Rule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The transport protocol for the external endpoint. Possible values are `Udp`, `Tcp` or `All`.
  required final pulumi.Input<String> protocol,

  /// Receive bidirectional TCP Reset on TCP flow idle timeout or unexpected connection termination. This element is only used when the protocol is set to TCP.
  final pulumi.Input<bool?>? tcpResetEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedOutboundPorts': ?allocatedOutboundPorts,
      'backendAddressPoolId': backendAddressPoolId,
      'enableTcpReset': ?enableTcpReset,
      'frontendIpConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<OutboundRuleFrontendIpConfiguration>,
            List<Map<String, dynamic>>
          >(
            frontendIpConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  OutboundRuleFrontendIpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'loadbalancerId': loadbalancerId,
      'name': ?name,
      'protocol': protocol,
      'tcpResetEnabled': ?tcpResetEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedOutboundPorts: pulumi.decodeOptionalInput(
        map['allocatedOutboundPorts'],
        pulumi.decodeInt,
      ),
      backendAddressPoolId: pulumi.decodeInput(
        map['backendAddressPoolId'],
        pulumi.decodeString,
      ),
      enableTcpReset: pulumi.decodeOptionalInput(
        map['enableTcpReset'],
        pulumi.decodeBool,
      ),
      frontendIpConfigurations: pulumi.decodeOptionalInput(
        map['frontendIpConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          OutboundRuleFrontendIpConfiguration.fromMap,
        ),
      ),
      idleTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      loadbalancerId: pulumi.decodeInput(
        map['loadbalancerId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      tcpResetEnabled: pulumi.decodeOptionalInput(
        map['tcpResetEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
