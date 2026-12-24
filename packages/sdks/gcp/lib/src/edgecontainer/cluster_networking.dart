// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNetworking({
  /// All pods in the cluster are assigned an RFC1918 IPv4 address from these
  /// blocks. Only a single block is supported. This field cannot be changed
  /// after creation.
  required final pulumi.Input<List<String>> clusterIpv4CidrBlocks,

  /// If specified, dual stack mode is enabled and all pods in the cluster are
  /// assigned an IPv6 address from these blocks alongside from an IPv4
  /// address. Only a single block is supported. This field cannot be changed
  /// after creation.
  final pulumi.Input<List<String>?>? clusterIpv6CidrBlocks,

  /// (Output)
  /// IP addressing type of this cluster i.e. SINGLESTACK_V4 vs DUALSTACK_V4_V6.
  final pulumi.Input<String?>? networkType,

  /// All services in the cluster are assigned an RFC1918 IPv4 address from these
  /// blocks. Only a single block is supported. This field cannot be changed
  /// after creation.
  required final pulumi.Input<List<String>> servicesIpv4CidrBlocks,

  /// If specified, dual stack mode is enabled and all services in the cluster are
  /// assigned an IPv6 address from these blocks alongside from an IPv4
  /// address. Only a single block is supported. This field cannot be changed
  /// after creation.
  final pulumi.Input<List<String>?>? servicesIpv6CidrBlocks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterIpv4CidrBlocks': clusterIpv4CidrBlocks,
      'clusterIpv6CidrBlocks': ?clusterIpv6CidrBlocks,
      'networkType': ?networkType,
      'servicesIpv4CidrBlocks': servicesIpv4CidrBlocks,
      'servicesIpv6CidrBlocks': ?servicesIpv6CidrBlocks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterIpv4CidrBlocks: pulumi.decodeInput(
        map['clusterIpv4CidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clusterIpv6CidrBlocks: pulumi.decodeOptionalInput(
        map['clusterIpv6CidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkType: pulumi.decodeOptionalInput(
        map['networkType'],
        pulumi.decodeString,
      ),
      servicesIpv4CidrBlocks: pulumi.decodeInput(
        map['servicesIpv4CidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      servicesIpv6CidrBlocks: pulumi.decodeOptionalInput(
        map['servicesIpv6CidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
