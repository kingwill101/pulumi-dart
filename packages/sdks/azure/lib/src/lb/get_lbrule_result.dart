// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getLBRule.
class const GetLBRuleResult({
  /// A reference to a Backend Address Pool over which this Load Balancing Rule operates.
  final String? backendAddressPoolId,

  /// The port used for internal connections on the endpoint.
  final int? backendPort,

  /// If outbound SNAT is enabled for this Load Balancer Rule.
  final bool? disableOutboundSnat,

  /// If Floating IPs are enabled for this Load Balancer Rule
  final bool? enableFloatingIp,

  /// If TCP Reset is enabled for this Load Balancer Rule.
  final bool? enableTcpReset,
  final bool? floatingIpEnabled,

  /// The name of the frontend IP configuration to which the rule is associated.
  final String? frontendIpConfigurationName,

  /// The port for the external endpoint.
  final int? frontendPort,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Specifies the idle timeout in minutes for TCP connections.
  final int? idleTimeoutInMinutes,

  /// Specifies the load balancing distribution type used by the Load Balancer.
  final String? loadDistribution,
  final String? loadbalancerId,
  final String? name,

  /// A reference to a Probe used by this Load Balancing Rule.
  final String? probeId,

  /// The transport protocol for the external endpoint.
  final String? protocol,
  final bool? tcpResetEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPoolId': ?backendAddressPoolId,
      'backendPort': ?backendPort,
      'disableOutboundSnat': ?disableOutboundSnat,
      'enableFloatingIp': ?enableFloatingIp,
      'enableTcpReset': ?enableTcpReset,
      'floatingIpEnabled': ?floatingIpEnabled,
      'frontendIpConfigurationName': ?frontendIpConfigurationName,
      'frontendPort': ?frontendPort,
      'id': ?id,
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'loadDistribution': ?loadDistribution,
      'loadbalancerId': ?loadbalancerId,
      'name': ?name,
      'probeId': ?probeId,
      'protocol': ?protocol,
      'tcpResetEnabled': ?tcpResetEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPoolId: pulumi.decodeOptional(
        map['backendAddressPoolId'],
        pulumi.decodeString,
      ),
      backendPort: pulumi.decodeOptional(map['backendPort'], pulumi.decodeInt),
      disableOutboundSnat: pulumi.decodeOptional(
        map['disableOutboundSnat'],
        pulumi.decodeBool,
      ),
      enableFloatingIp: pulumi.decodeOptional(
        map['enableFloatingIp'],
        pulumi.decodeBool,
      ),
      enableTcpReset: pulumi.decodeOptional(
        map['enableTcpReset'],
        pulumi.decodeBool,
      ),
      floatingIpEnabled: pulumi.decodeOptional(
        map['floatingIpEnabled'],
        pulumi.decodeBool,
      ),
      frontendIpConfigurationName: pulumi.decodeOptional(
        map['frontendIpConfigurationName'],
        pulumi.decodeString,
      ),
      frontendPort: pulumi.decodeOptional(
        map['frontendPort'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      idleTimeoutInMinutes: pulumi.decodeOptional(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      loadDistribution: pulumi.decodeOptional(
        map['loadDistribution'],
        pulumi.decodeString,
      ),
      loadbalancerId: pulumi.decodeOptional(
        map['loadbalancerId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      probeId: pulumi.decodeOptional(map['probeId'], pulumi.decodeString),
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
      tcpResetEnabled: pulumi.decodeOptional(
        map['tcpResetEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
