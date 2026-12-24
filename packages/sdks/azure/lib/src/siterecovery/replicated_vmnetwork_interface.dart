// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReplicatedVMNetworkInterface({
  /// Id of the public IP object to use when a test failover is done.
  final pulumi.Input<String?>? failoverTestPublicIpAddressId,

  /// Static IP to assign when a test failover is done.
  final pulumi.Input<String?>? failoverTestStaticIp,

  /// Name of the subnet to use when a test failover is done.
  final pulumi.Input<String?>? failoverTestSubnetName,

  /// A list of IDs of Load Balancer Backend Address Pools to use when a failover is done.
  final pulumi.Input<List<String>?>? recoveryLoadBalancerBackendAddressPoolIds,

  /// Id of the public IP object to use when a failover is done.
  final pulumi.Input<String?>? recoveryPublicIpAddressId,

  /// (Required if the networkInterface block is specified) Id source network interface.
  final pulumi.Input<String?>? sourceNetworkInterfaceId,

  /// Static IP to assign when a failover is done.
  final pulumi.Input<String?>? targetStaticIp,

  /// Name of the subnet to use when a failover is done.
  final pulumi.Input<String?>? targetSubnetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failoverTestPublicIpAddressId': ?failoverTestPublicIpAddressId,
      'failoverTestStaticIp': ?failoverTestStaticIp,
      'failoverTestSubnetName': ?failoverTestSubnetName,
      'recoveryLoadBalancerBackendAddressPoolIds':
          ?recoveryLoadBalancerBackendAddressPoolIds,
      'recoveryPublicIpAddressId': ?recoveryPublicIpAddressId,
      'sourceNetworkInterfaceId': ?sourceNetworkInterfaceId,
      'targetStaticIp': ?targetStaticIp,
      'targetSubnetName': ?targetSubnetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failoverTestPublicIpAddressId: pulumi.decodeOptionalInput(
        map['failoverTestPublicIpAddressId'],
        pulumi.decodeString,
      ),
      failoverTestStaticIp: pulumi.decodeOptionalInput(
        map['failoverTestStaticIp'],
        pulumi.decodeString,
      ),
      failoverTestSubnetName: pulumi.decodeOptionalInput(
        map['failoverTestSubnetName'],
        pulumi.decodeString,
      ),
      recoveryLoadBalancerBackendAddressPoolIds: pulumi.decodeOptionalInput(
        map['recoveryLoadBalancerBackendAddressPoolIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      recoveryPublicIpAddressId: pulumi.decodeOptionalInput(
        map['recoveryPublicIpAddressId'],
        pulumi.decodeString,
      ),
      sourceNetworkInterfaceId: pulumi.decodeOptionalInput(
        map['sourceNetworkInterfaceId'],
        pulumi.decodeString,
      ),
      targetStaticIp: pulumi.decodeOptionalInput(
        map['targetStaticIp'],
        pulumi.decodeString,
      ),
      targetSubnetName: pulumi.decodeOptionalInput(
        map['targetSubnetName'],
        pulumi.decodeString,
      ),
    );
  }
}
