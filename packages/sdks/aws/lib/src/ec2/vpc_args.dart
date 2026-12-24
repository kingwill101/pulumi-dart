// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_vpc_vpc_args_doc}
/// The set of arguments for Vpc.
/// {@endtemplate}
/// {@macro pulumi_ec2_vpc_vpc_args_doc}
class const VpcArgs({
  /// Requests an Amazon-provided IPv6 CIDR block with a /56 prefix length for the VPC. You cannot specify the range of IP addresses, or the size of the CIDR block. Default is `false`. Conflicts with `ipv6IpamPoolId`.
  final pulumi.Input<bool?>? assignGeneratedIpv6CidrBlock,

  /// IPv4 CIDR block for the VPC. CIDR can be explicitly set or it can be derived from IPAM using `ipv4NetmaskLength`.
  final pulumi.Input<String?>? cidrBlock,

  /// Whether to enable DNS hostnames in the VPC. Defaults to `false`.
  final pulumi.Input<bool?>? enableDnsHostnames,

  /// Whether to enable DNS support in the VPC. Defaults to `true`.
  final pulumi.Input<bool?>? enableDnsSupport,

  /// Whether to enable Network Address Usage metrics for your VPC. Defaults to `false`.
  final pulumi.Input<bool?>? enableNetworkAddressUsageMetrics,

  /// Tenancy option for instances launched into the VPC. Default is `default`, which ensures that EC2 instances launched in this VPC use the EC2 instance tenancy attribute specified when the EC2 instance is launched. The only other option is `dedicated`, which ensures that EC2 instances launched in this VPC are run on dedicated tenancy instances regardless of the tenancy attribute specified at launch. This has a dedicated per region fee of $2 per hour, plus an hourly per instance usage fee.
  final pulumi.Input<String?>? instanceTenancy,

  /// ID of an IPv4 IPAM pool you want to use for allocating this VPC's CIDR. IPAM is a VPC feature that you can use to automate your IP address management workflows including assigning, tracking, troubleshooting, and auditing IP addresses across AWS Regions and accounts. Using IPAM you can monitor IP address usage throughout your AWS Organization.
  final pulumi.Input<String?>? ipv4IpamPoolId,

  /// Netmask length of the IPv4 CIDR you want to allocate to this VPC. Requires specifying a `ipv4IpamPoolId`.
  final pulumi.Input<int?>? ipv4NetmaskLength,

  /// IPv6 CIDR block to request from an IPAM Pool. Can be set explicitly or derived from IPAM using `ipv6NetmaskLength`.
  final pulumi.Input<String?>? ipv6CidrBlock,

  /// By default when an IPv6 CIDR is assigned to a VPC a default ipv6CidrBlockNetworkBorderGroup will be set to the region of the VPC. This can be changed to restrict advertisement of public addresses to specific Network Border Groups such as LocalZones.
  final pulumi.Input<String?>? ipv6CidrBlockNetworkBorderGroup,

  /// IPAM Pool ID for a IPv6 pool. Conflicts with `assignGeneratedIpv6CidrBlock`.
  final pulumi.Input<String?>? ipv6IpamPoolId,

  /// Netmask length to request from IPAM Pool. Conflicts with `ipv6CidrBlock`. This can be omitted if IPAM pool as a `allocationDefaultNetmaskLength` set. Valid values are from `44` to `60` in increments of 4.
  final pulumi.Input<int?>? ipv6NetmaskLength,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignGeneratedIpv6CidrBlock': ?assignGeneratedIpv6CidrBlock,
      'cidrBlock': ?cidrBlock,
      'enableDnsHostnames': ?enableDnsHostnames,
      'enableDnsSupport': ?enableDnsSupport,
      'enableNetworkAddressUsageMetrics': ?enableNetworkAddressUsageMetrics,
      'instanceTenancy': ?instanceTenancy,
      'ipv4IpamPoolId': ?ipv4IpamPoolId,
      'ipv4NetmaskLength': ?ipv4NetmaskLength,
      'ipv6CidrBlock': ?ipv6CidrBlock,
      'ipv6CidrBlockNetworkBorderGroup': ?ipv6CidrBlockNetworkBorderGroup,
      'ipv6IpamPoolId': ?ipv6IpamPoolId,
      'ipv6NetmaskLength': ?ipv6NetmaskLength,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignGeneratedIpv6CidrBlock: pulumi.decodeOptionalInput(
        map['assignGeneratedIpv6CidrBlock'],
        pulumi.decodeBool,
      ),
      cidrBlock: pulumi.decodeOptionalInput(
        map['cidrBlock'],
        pulumi.decodeString,
      ),
      enableDnsHostnames: pulumi.decodeOptionalInput(
        map['enableDnsHostnames'],
        pulumi.decodeBool,
      ),
      enableDnsSupport: pulumi.decodeOptionalInput(
        map['enableDnsSupport'],
        pulumi.decodeBool,
      ),
      enableNetworkAddressUsageMetrics: pulumi.decodeOptionalInput(
        map['enableNetworkAddressUsageMetrics'],
        pulumi.decodeBool,
      ),
      instanceTenancy: pulumi.decodeOptionalInput(
        map['instanceTenancy'],
        pulumi.decodeString,
      ),
      ipv4IpamPoolId: pulumi.decodeOptionalInput(
        map['ipv4IpamPoolId'],
        pulumi.decodeString,
      ),
      ipv4NetmaskLength: pulumi.decodeOptionalInput(
        map['ipv4NetmaskLength'],
        pulumi.decodeInt,
      ),
      ipv6CidrBlock: pulumi.decodeOptionalInput(
        map['ipv6CidrBlock'],
        pulumi.decodeString,
      ),
      ipv6CidrBlockNetworkBorderGroup: pulumi.decodeOptionalInput(
        map['ipv6CidrBlockNetworkBorderGroup'],
        pulumi.decodeString,
      ),
      ipv6IpamPoolId: pulumi.decodeOptionalInput(
        map['ipv6IpamPoolId'],
        pulumi.decodeString,
      ),
      ipv6NetmaskLength: pulumi.decodeOptionalInput(
        map['ipv6NetmaskLength'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
