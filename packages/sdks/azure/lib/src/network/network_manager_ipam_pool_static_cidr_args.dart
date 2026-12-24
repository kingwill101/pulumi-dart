// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_network_manager_ipam_pool_static_cidr_network_manager_ipam_pool_static_cidr_args_doc}
/// The set of arguments for NetworkManagerIpamPoolStaticCidr.
/// {@endtemplate}
/// {@macro pulumi_network_network_manager_ipam_pool_static_cidr_network_manager_ipam_pool_static_cidr_args_doc}
class const NetworkManagerIpamPoolStaticCidrArgs({
  /// Specifies a list of IPv4 or IPv6 IP address prefixes which will be allocated to the Static CIDR.
  ///
  /// &gt; **Note:** Exactly one of `addressPrefixes` or `numberOfIpAddressesToAllocate` must be specified.
  final pulumi.Input<List<String>?>? addressPrefixes,

  /// The ID of the Network Manager IP Address Management (IPAM) Pool. Changing this forces a new Network Manager IPAM Pool Static CIDR to be created.
  required final pulumi.Input<String> ipamPoolId,

  /// The name which should be used for this Network Manager IPAM Pool Static CIDR. Changing this forces a new Network Manager IPAM Pool Static CIDR to be created.
  final pulumi.Input<String?>? name,

  /// The number of IP addresses to allocate to the Static CIDR. The value must be a string representing a positive integer which is a positive power of 2, e.g., `"16"`.
  ///
  /// &gt; **Note:** Exactly one of `addressPrefixes` or `numberOfIpAddressesToAllocate` must be specified.
  final pulumi.Input<String?>? numberOfIpAddressesToAllocate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefixes': ?addressPrefixes,
      'ipamPoolId': ipamPoolId,
      'name': ?name,
      'numberOfIpAddressesToAllocate': ?numberOfIpAddressesToAllocate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefixes: pulumi.decodeOptionalInput(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipamPoolId: pulumi.decodeInput(map['ipamPoolId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      numberOfIpAddressesToAllocate: pulumi.decodeOptionalInput(
        map['numberOfIpAddressesToAllocate'],
        pulumi.decodeString,
      ),
    );
  }
}
