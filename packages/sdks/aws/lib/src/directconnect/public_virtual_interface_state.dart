// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering PublicVirtualInterface resources.
class const PublicVirtualInterfaceState({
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

  /// The authentication key for BGP configuration.
  final pulumi.Input<String?>? bgpAuthKey,

  /// The ID of the Direct Connect connection (or LAG) on which to create the virtual interface.
  final pulumi.Input<String?>? connectionId,

  /// The IPv4 CIDR destination address to which Amazon should send traffic. Required for IPv4 BGP peers.
  final pulumi.Input<String?>? customerAddress,

  /// The name for the virtual interface.
  final pulumi.Input<String?>? name,

  /// Maximum bandwidth allocation for the virtual interface, restricting the bandwidth it can use on the parent connection. Specify a supported bandwidth value without a space (for example, `50Mbps`, `1Gbps`, or `10Gbps`); the value cannot exceed the bandwidth of the parent connection or link aggregation group (LAG), and supported values range up to `1.6Tbps`. See the [VIF Rate Limiters documentation](https://docs.aws.amazon.com/directconnect/latest/UserGuide/vif-rate-limiters.html) for the full list of supported values. Rate Limiters are supported only on Direct Connect dedicated connections (including LAGs); they are not supported on hosted connections.
  final pulumi.Input<String?>? rateLimit,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A list of routes to be advertised to the AWS network in this region.
  final pulumi.Input<List<String>?>? routeFilterPrefixes,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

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
      'bgpAuthKey': ?bgpAuthKey,
      'connectionId': ?connectionId,
      'customerAddress': ?customerAddress,
      'name': ?name,
      'rateLimit': ?rateLimit,
      'region': ?region,
      'routeFilterPrefixes': ?routeFilterPrefixes,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      rateLimit: pulumi.decodeOptionalInput(
        map['rateLimit'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routeFilterPrefixes: pulumi.decodeOptionalInput(
        map['routeFilterPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vlan: pulumi.decodeOptionalInput(map['vlan'], pulumi.decodeInt),
    );
  }
}
