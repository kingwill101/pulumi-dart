// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// {@template pulumi_network_inbound_nat_rule_args_doc}
/// The set of arguments for InboundNatRule.
/// {@endtemplate}
/// {@macro pulumi_network_inbound_nat_rule_args_doc}
class const InboundNatRuleArgs({
  /// A reference to backendAddressPool resource.
  final pulumi.Input<SubResource?>? backendAddressPool,

  /// The port used for the internal endpoint. Acceptable values range from 1 to 65535.
  final pulumi.Input<int?>? backendPort,

  /// Configures a virtual machine's endpoint for the floating IP capability required to configure a SQL AlwaysOn Availability Group. This setting is required when using the SQL AlwaysOn Availability Groups in SQL server. This setting can't be changed after you create the endpoint.
  final pulumi.Input<bool?>? enableFloatingIP,

  /// Receive bidirectional TCP Reset on TCP flow idle timeout or unexpected connection termination. This element is only used when the protocol is set to TCP.
  final pulumi.Input<bool?>? enableTcpReset,

  /// A reference to frontend IP addresses.
  final pulumi.Input<SubResource?>? frontendIPConfiguration,

  /// The port for the external endpoint. Port numbers for each rule must be unique within the Load Balancer. Acceptable values range from 1 to 65534.
  final pulumi.Input<int?>? frontendPort,

  /// The port range end for the external endpoint. This property is used together with BackendAddressPool and FrontendPortRangeStart. Individual inbound NAT rule port mappings will be created for each backend address from BackendAddressPool. Acceptable values range from 1 to 65534.
  final pulumi.Input<int?>? frontendPortRangeEnd,

  /// The port range start for the external endpoint. This property is used together with BackendAddressPool and FrontendPortRangeEnd. Individual inbound NAT rule port mappings will be created for each backend address from BackendAddressPool. Acceptable values range from 1 to 65534.
  final pulumi.Input<int?>? frontendPortRangeStart,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The timeout for the TCP idle connection. The value can be set between 4 and 30 minutes. The default value is 4 minutes. This element is only used when the protocol is set to TCP.
  final pulumi.Input<int?>? idleTimeoutInMinutes,

  /// The name of the inbound NAT rule.
  final pulumi.Input<String?>? inboundNatRuleName,

  /// The name of the load balancer.
  required final pulumi.Input<String> loadBalancerName,

  /// The name of the resource that is unique within the set of inbound NAT rules used by the load balancer. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The reference to the transport protocol used by the load balancing rule.
  final pulumi.Input<dynamic>? protocol,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPool':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(backendAddressPool, (value) => value.toMap()),
      'backendPort': ?backendPort,
      'enableFloatingIP': ?enableFloatingIP,
      'enableTcpReset': ?enableTcpReset,
      'frontendIPConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(frontendIPConfiguration, (value) => value.toMap()),
      'frontendPort': ?frontendPort,
      'frontendPortRangeEnd': ?frontendPortRangeEnd,
      'frontendPortRangeStart': ?frontendPortRangeStart,
      'id': ?id,
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'inboundNatRuleName': ?inboundNatRuleName,
      'loadBalancerName': loadBalancerName,
      'name': ?name,
      'protocol': ?protocol,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPool: pulumi.decodeOptionalObjectInput(
        map['backendAddressPool'],
        SubResource.fromMap,
      ),
      backendPort: pulumi.decodeOptionalInput(
        map['backendPort'],
        pulumi.decodeInt,
      ),
      enableFloatingIP: pulumi.decodeOptionalInput(
        map['enableFloatingIP'],
        pulumi.decodeBool,
      ),
      enableTcpReset: pulumi.decodeOptionalInput(
        map['enableTcpReset'],
        pulumi.decodeBool,
      ),
      frontendIPConfiguration: pulumi.decodeOptionalObjectInput(
        map['frontendIPConfiguration'],
        SubResource.fromMap,
      ),
      frontendPort: pulumi.decodeOptionalInput(
        map['frontendPort'],
        pulumi.decodeInt,
      ),
      frontendPortRangeEnd: pulumi.decodeOptionalInput(
        map['frontendPortRangeEnd'],
        pulumi.decodeInt,
      ),
      frontendPortRangeStart: pulumi.decodeOptionalInput(
        map['frontendPortRangeStart'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      idleTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      inboundNatRuleName: pulumi.decodeOptionalInput(
        map['inboundNatRuleName'],
        pulumi.decodeString,
      ),
      loadBalancerName: pulumi.decodeInput(
        map['loadBalancerName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(map['protocol'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
