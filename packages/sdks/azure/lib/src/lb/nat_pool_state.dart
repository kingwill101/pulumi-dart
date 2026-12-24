// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NatPool resources.
class const NatPoolState({
  /// The port used for the internal endpoint. Possible values range between 1 and 65535, inclusive.
  final pulumi.Input<int?>? backendPort,

  /// Are the floating IPs enabled for this Load Balancer Rule? A floating IP is reassigned to a secondary server in case the primary server fails. Required to configure a SQL AlwaysOn Availability Group.
  final pulumi.Input<bool?>? floatingIpEnabled,
  final pulumi.Input<String?>? frontendIpConfigurationId,

  /// The name of the frontend IP configuration exposing this rule.
  final pulumi.Input<String?>? frontendIpConfigurationName,

  /// The last port number in the range of external ports that will be used to provide Inbound NAT to NICs associated with this Load Balancer. Possible values range between 1 and 65534, inclusive.
  final pulumi.Input<int?>? frontendPortEnd,

  /// The first port number in the range of external ports that will be used to provide Inbound NAT to NICs associated with this Load Balancer. Possible values range between 1 and 65534, inclusive.
  final pulumi.Input<int?>? frontendPortStart,

  /// Specifies the idle timeout in minutes for TCP connections. Valid values are between `4` and `30`. Defaults to `4`.
  final pulumi.Input<int?>? idleTimeoutInMinutes,

  /// The ID of the Load Balancer in which to create the NAT pool. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? loadbalancerId,

  /// Specifies the name of the NAT pool. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The transport protocol for the external endpoint. Possible values are `All`, `Tcp` and `Udp`.
  final pulumi.Input<String?>? protocol,

  /// The name of the resource group in which to create the resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// Is TCP Reset enabled for this Load Balancer Rule?
  final pulumi.Input<bool?>? tcpResetEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendPort': ?backendPort,
      'floatingIpEnabled': ?floatingIpEnabled,
      'frontendIpConfigurationId': ?frontendIpConfigurationId,
      'frontendIpConfigurationName': ?frontendIpConfigurationName,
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
      backendPort: pulumi.decodeOptionalInput(
        map['backendPort'],
        pulumi.decodeInt,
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
