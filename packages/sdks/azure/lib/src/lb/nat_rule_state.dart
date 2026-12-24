// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NatRule resources.
class const NatRuleState({
  /// Specifies a reference to backendAddressPool resource.
  final pulumi.Input<String?>? backendAddressPoolId,
  final pulumi.Input<String?>? backendIpConfigurationId,

  /// The port used for internal connections on the endpoint. Possible values range between 1 and 65535, inclusive.
  final pulumi.Input<int?>? backendPort,
  final pulumi.Input<bool?>? enableFloatingIp,
  final pulumi.Input<bool?>? enableTcpReset,

  /// Are the Floating IPs enabled for this Load Balancer Rule? A "floating" IP is reassigned to a secondary server in case the primary server fails. Required to configure a SQL AlwaysOn Availability Group. Defaults to `false`.
  final pulumi.Input<bool?>? floatingIpEnabled,
  final pulumi.Input<String?>? frontendIpConfigurationId,

  /// The name of the frontend IP configuration exposing this rule.
  final pulumi.Input<String?>? frontendIpConfigurationName,

  /// The port for the external endpoint. Port numbers for each Rule must be unique within the Load Balancer. Possible values range between 1 and 65534, inclusive.
  final pulumi.Input<int?>? frontendPort,

  /// The port range end for the external endpoint. This property is used together with BackendAddressPool and FrontendPortRangeStart. Individual inbound NAT rule port mappings will be created for each backend address from BackendAddressPool. Acceptable values range from 1 to 65534, inclusive.
  final pulumi.Input<int?>? frontendPortEnd,

  /// The port range start for the external endpoint. This property is used together with BackendAddressPool and FrontendPortRangeEnd. Individual inbound NAT rule port mappings will be created for each backend address from BackendAddressPool. Acceptable values range from 1 to 65534, inclusive.
  final pulumi.Input<int?>? frontendPortStart,

  /// Specifies the idle timeout in minutes for TCP connections. Valid values are between `4` and `30` minutes. Defaults to `4` minutes.
  final pulumi.Input<int?>? idleTimeoutInMinutes,

  /// The ID of the Load Balancer in which to create the NAT Rule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? loadbalancerId,

  /// Specifies the name of the NAT Rule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The transport protocol for the external endpoint. Possible values are `Udp`, `Tcp` or `All`.
  final pulumi.Input<String?>? protocol,

  /// The name of the resource group in which to create the resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// Is TCP Reset enabled for this Load Balancer Rule?
  final pulumi.Input<bool?>? tcpResetEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPoolId': ?backendAddressPoolId,
      'backendIpConfigurationId': ?backendIpConfigurationId,
      'backendPort': ?backendPort,
      'enableFloatingIp': ?enableFloatingIp,
      'enableTcpReset': ?enableTcpReset,
      'floatingIpEnabled': ?floatingIpEnabled,
      'frontendIpConfigurationId': ?frontendIpConfigurationId,
      'frontendIpConfigurationName': ?frontendIpConfigurationName,
      'frontendPort': ?frontendPort,
      'frontendPortEnd': ?frontendPortEnd,
      'frontendPortStart': ?frontendPortStart,
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'loadbalancerId': ?loadbalancerId,
      'name': ?name,
      'protocol': ?protocol,
      'resourceGroupName': ?resourceGroupName,
      'tcpResetEnabled': ?tcpResetEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPoolId: pulumi.decodeOptionalInput(
        map['backendAddressPoolId'],
        pulumi.decodeString,
      ),
      backendIpConfigurationId: pulumi.decodeOptionalInput(
        map['backendIpConfigurationId'],
        pulumi.decodeString,
      ),
      backendPort: pulumi.decodeOptionalInput(
        map['backendPort'],
        pulumi.decodeInt,
      ),
      enableFloatingIp: pulumi.decodeOptionalInput(
        map['enableFloatingIp'],
        pulumi.decodeBool,
      ),
      enableTcpReset: pulumi.decodeOptionalInput(
        map['enableTcpReset'],
        pulumi.decodeBool,
      ),
      floatingIpEnabled: pulumi.decodeOptionalInput(
        map['floatingIpEnabled'],
        pulumi.decodeBool,
      ),
      frontendIpConfigurationId: pulumi.decodeOptionalInput(
        map['frontendIpConfigurationId'],
        pulumi.decodeString,
      ),
      frontendIpConfigurationName: pulumi.decodeOptionalInput(
        map['frontendIpConfigurationName'],
        pulumi.decodeString,
      ),
      frontendPort: pulumi.decodeOptionalInput(
        map['frontendPort'],
        pulumi.decodeInt,
      ),
      frontendPortEnd: pulumi.decodeOptionalInput(
        map['frontendPortEnd'],
        pulumi.decodeInt,
      ),
      frontendPortStart: pulumi.decodeOptionalInput(
        map['frontendPortStart'],
        pulumi.decodeInt,
      ),
      idleTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      loadbalancerId: pulumi.decodeOptionalInput(
        map['loadbalancerId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tcpResetEnabled: pulumi.decodeOptionalInput(
        map['tcpResetEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
