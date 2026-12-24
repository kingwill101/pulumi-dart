// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_directconnect_private_virtual_interface_private_virtual_interface_args_doc}
/// The set of arguments for PrivateVirtualInterface.
/// {@endtemplate}
/// {@macro pulumi_directconnect_private_virtual_interface_private_virtual_interface_args_doc}
class const PrivateVirtualInterfaceArgs({
  /// The address family for the BGP peer. `ipv4 ` or `ipv6`.
  required final pulumi.Input<String> addressFamily,

  /// The IPv4 CIDR address to use to send traffic to Amazon. Required for IPv4 BGP peers.
  final pulumi.Input<String?>? amazonAddress,

  /// BGP autonomous system number as an integer between `1` and `2147483646`. For larger values, use `bgpAsnLong`. Exactly one of `bgpAsn` or `bgpAsnLong` must be specified.
  final pulumi.Input<int?>? bgpAsn,

  /// BGP autonomous system number as an asplain decimal string between `1` and `4294967294`. This argument also accepts values in the `bgpAsn` range. Exactly one of `bgpAsn` or `bgpAsnLong` must be specified.
  final pulumi.Input<String?>? bgpAsnLong,

  /// The authentication key for BGP configuration.
  final pulumi.Input<String?>? bgpAuthKey,

  /// The ID of the Direct Connect connection (or LAG) on which to create the virtual interface.
  required final pulumi.Input<String> connectionId,

  /// The IPv4 CIDR destination address to which Amazon should send traffic. Required for IPv4 BGP peers.
  final pulumi.Input<String?>? customerAddress,

  /// The ID of the Direct Connect gateway to which to connect the virtual interface.
  final pulumi.Input<String?>? dxGatewayId,

  /// The maximum transmission unit (MTU) is the size, in bytes, of the largest permissible packet that can be passed over the connection.
  /// The MTU of a virtual private interface can be either `1500` or `9001` (jumbo frames). Default is `1500`.
  final pulumi.Input<int?>? mtu,

  /// The name for the virtual interface.
  final pulumi.Input<String?>? name,

  /// The number of inbound IPv4 route prefixes to allocate to the virtual interface. Must be at least `0`. If not specified, AWS applies the default allocation of `100`.
  final pulumi.Input<int?>? prefixPoolAllocatedCountIpv4,

  /// The number of inbound IPv6 route prefixes to allocate to the virtual interface. Must be at least `0`. If not specified, AWS applies the default allocation of `100`.
  final pulumi.Input<int?>? prefixPoolAllocatedCountIpv6,

  /// Maximum bandwidth allocation for the virtual interface, restricting the bandwidth it can use on the parent connection. Specify a supported bandwidth value without a space (for example, `50Mbps`, `1Gbps`, or `10Gbps`); the value cannot exceed the bandwidth of the parent connection or link aggregation group (LAG), and supported values range up to `1.6Tbps`. See the [VIF Rate Limiters documentation](https://docs.aws.amazon.com/directconnect/latest/UserGuide/vif-rate-limiters.html) for the full list of supported values. Rate Limiters are supported only on Direct Connect dedicated connections (including LAGs); they are not supported on hosted connections.
  final pulumi.Input<String?>? rateLimit,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Indicates whether to enable or disable SiteLink.
  final pulumi.Input<bool?>? sitelinkEnabled,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The VLAN ID.
  required final pulumi.Input<int> vlan,

  /// The ID of the virtual private gateway to which to connect the virtual interface.
  final pulumi.Input<String?>? vpnGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressFamily': addressFamily,
      'amazonAddress': ?amazonAddress,
      'bgpAsn': ?bgpAsn,
      'bgpAsnLong': ?bgpAsnLong,
      'bgpAuthKey': ?bgpAuthKey,
      'connectionId': connectionId,
      'customerAddress': ?customerAddress,
      'dxGatewayId': ?dxGatewayId,
      'mtu': ?mtu,
      'name': ?name,
      'prefixPoolAllocatedCountIpv4': ?prefixPoolAllocatedCountIpv4,
      'prefixPoolAllocatedCountIpv6': ?prefixPoolAllocatedCountIpv6,
      'rateLimit': ?rateLimit,
      'region': ?region,
      'sitelinkEnabled': ?sitelinkEnabled,
      'tags': ?tags,
      'vlan': vlan,
      'vpnGatewayId': ?vpnGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressFamily: pulumi.decodeInput(
        map['addressFamily'],
        pulumi.decodeString,
      ),
      amazonAddress: pulumi.decodeOptionalInput(
        map['amazonAddress'],
        pulumi.decodeString,
      ),
      bgpAsn: pulumi.decodeOptionalInput(map['bgpAsn'], pulumi.decodeInt),
      bgpAsnLong: pulumi.decodeOptionalInput(
        map['bgpAsnLong'],
        pulumi.decodeString,
      ),
      bgpAuthKey: pulumi.decodeOptionalInput(
        map['bgpAuthKey'],
        pulumi.decodeString,
      ),
      connectionId: pulumi.decodeInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      customerAddress: pulumi.decodeOptionalInput(
        map['customerAddress'],
        pulumi.decodeString,
      ),
      dxGatewayId: pulumi.decodeOptionalInput(
        map['dxGatewayId'],
        pulumi.decodeString,
      ),
      mtu: pulumi.decodeOptionalInput(map['mtu'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      prefixPoolAllocatedCountIpv4: pulumi.decodeOptionalInput(
        map['prefixPoolAllocatedCountIpv4'],
        pulumi.decodeInt,
      ),
      prefixPoolAllocatedCountIpv6: pulumi.decodeOptionalInput(
        map['prefixPoolAllocatedCountIpv6'],
        pulumi.decodeInt,
      ),
      rateLimit: pulumi.decodeOptionalInput(
        map['rateLimit'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sitelinkEnabled: pulumi.decodeOptionalInput(
        map['sitelinkEnabled'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vlan: pulumi.decodeInput(map['vlan'], pulumi.decodeInt),
      vpnGatewayId: pulumi.decodeOptionalInput(
        map['vpnGatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
