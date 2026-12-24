// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering HostedTransitVirtualInterface resources.
class const HostedTransitVirtualInterfaceState({
  /// The address family for the BGP peer. `ipv4 ` or `ipv6`.
  final pulumi.Input<String?>? addressFamily,

  /// The IPv4 CIDR address to use to send traffic to Amazon. Required for IPv4 BGP peers.
  final pulumi.Input<String?>? amazonAddress,
  final pulumi.Input<String?>? amazonSideAsn,

  /// The ARN of the virtual interface.
  final pulumi.Input<String?>? arn,

  /// The Direct Connect endpoint on which the virtual interface terminates.
  final pulumi.Input<String?>? awsDevice,

  /// BGP autonomous system number as an integer between `1` and `2147483646`. For larger values, use `bgpAsnLong`. Exactly one of `bgpAsn` or `bgpAsnLong` must be specified.
  final pulumi.Input<int?>? bgpAsn,

  /// BGP autonomous system number as an asplain decimal string between `1` and `4294967294`. This argument also accepts values in the `bgpAsn` range. Exactly one of `bgpAsn` or `bgpAsnLong` must be specified.
  final pulumi.Input<String?>? bgpAsnLong,

  /// The authentication key for BGP configuration.
  final pulumi.Input<String?>? bgpAuthKey,

  /// The ID of the Direct Connect connection (or LAG) on which to create the virtual interface.
  final pulumi.Input<String?>? connectionId,

  /// The IPv4 CIDR destination address to which Amazon should send traffic. Required for IPv4 BGP peers.
  final pulumi.Input<String?>? customerAddress,

  /// Indicates whether jumbo frames (8500 MTU) are supported.
  final pulumi.Input<bool?>? jumboFrameCapable,

  /// The maximum transmission unit (MTU) is the size, in bytes, of the largest permissible packet that can be passed over the connection. The MTU of a virtual transit interface can be either `1500` or `8500` (jumbo frames). Default is `1500`.
  final pulumi.Input<int?>? mtu,

  /// The name for the virtual interface.
  final pulumi.Input<String?>? name,

  /// The AWS account that will own the new virtual interface.
  final pulumi.Input<String?>? ownerAccountId,

  /// The number of inbound IPv4 route prefixes allocated to the virtual interface.
  final pulumi.Input<int?>? prefixPoolAllocatedCountIpv4,

  /// The number of inbound IPv6 route prefixes allocated to the virtual interface.
  final pulumi.Input<int?>? prefixPoolAllocatedCountIpv6,

  /// Maximum bandwidth allocation for the virtual interface, restricting the bandwidth it can use on the parent connection. Specify a supported bandwidth value without a space (for example, `50Mbps`, `1Gbps`, or `10Gbps`); the value cannot exceed the bandwidth of the parent connection or link aggregation group (LAG), and supported values range up to `1.6Tbps`. See the [VIF Rate Limiters documentation](https://docs.aws.amazon.com/directconnect/latest/UserGuide/vif-rate-limiters.html) for the full list of supported values. Changing this forces a new resource to be created. Rate Limiters are supported only on Direct Connect dedicated connections (including LAGs); they are not supported on hosted connections.
  final pulumi.Input<String?>? rateLimit,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The VLAN ID.
  final pulumi.Input<int?>? vlan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressFamily': ?addressFamily,
      'amazonAddress': ?amazonAddress,
      'amazonSideAsn': ?amazonSideAsn,
      'arn': ?arn,
      'awsDevice': ?awsDevice,
      'bgpAsn': ?bgpAsn,
      'bgpAsnLong': ?bgpAsnLong,
      'bgpAuthKey': ?bgpAuthKey,
      'connectionId': ?connectionId,
      'customerAddress': ?customerAddress,
      'jumboFrameCapable': ?jumboFrameCapable,
      'mtu': ?mtu,
      'name': ?name,
      'ownerAccountId': ?ownerAccountId,
      'prefixPoolAllocatedCountIpv4': ?prefixPoolAllocatedCountIpv4,
      'prefixPoolAllocatedCountIpv6': ?prefixPoolAllocatedCountIpv6,
      'rateLimit': ?rateLimit,
      'region': ?region,
      'vlan': ?vlan,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressFamily: pulumi.decodeOptionalInput(
        map['addressFamily'],
        pulumi.decodeString,
      ),
      amazonAddress: pulumi.decodeOptionalInput(
        map['amazonAddress'],
        pulumi.decodeString,
      ),
      amazonSideAsn: pulumi.decodeOptionalInput(
        map['amazonSideAsn'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      awsDevice: pulumi.decodeOptionalInput(
        map['awsDevice'],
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
      connectionId: pulumi.decodeOptionalInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      customerAddress: pulumi.decodeOptionalInput(
        map['customerAddress'],
        pulumi.decodeString,
      ),
      jumboFrameCapable: pulumi.decodeOptionalInput(
        map['jumboFrameCapable'],
        pulumi.decodeBool,
      ),
      mtu: pulumi.decodeOptionalInput(map['mtu'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownerAccountId: pulumi.decodeOptionalInput(
        map['ownerAccountId'],
        pulumi.decodeString,
      ),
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
      vlan: pulumi.decodeOptionalInput(map['vlan'], pulumi.decodeInt),
    );
  }
}
