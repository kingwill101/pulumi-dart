// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_network_firewall_association.dart';

/// Input properties used for looking up and filtering Vpc resources.
class const VpcState({
  /// ARN of VPC.
  final pulumi.Input<String?>? arn,

  /// Requests an Amazon-provided IPv6 CIDR block with a /56 prefix length for the VPC. You cannot specify the range of IP addresses, or the size of the CIDR block. Default is `false`. Conflicts with `ipv6IpamPoolId`.
  final pulumi.Input<bool?>? assignGeneratedIpv6CidrBlock,

  /// IPv4 CIDR block for the VPC. CIDR can be explicitly set or it can be derived from IPAM using `ipv4NetmaskLength`.
  final pulumi.Input<String?>? cidrBlock,

  /// ID of the network ACL created by default on VPC creation.
  final pulumi.Input<String?>? defaultNetworkAclId,

  /// ID of the route table created by default on VPC creation.
  final pulumi.Input<String?>? defaultRouteTableId,

  /// ID of the security group created by default on VPC creation.
  final pulumi.Input<String?>? defaultSecurityGroupId,

  /// DHCP options ID of the desired VPC.
  final pulumi.Input<String?>? dhcpOptionsId,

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

  /// Association ID for the IPv6 CIDR block.
  final pulumi.Input<String?>? ipv6AssociationId,

  /// IPv6 CIDR block to request from an IPAM Pool. Can be set explicitly or derived from IPAM using `ipv6NetmaskLength`.
  final pulumi.Input<String?>? ipv6CidrBlock,

  /// By default when an IPv6 CIDR is assigned to a VPC a default ipv6CidrBlockNetworkBorderGroup will be set to the region of the VPC. This can be changed to restrict advertisement of public addresses to specific Network Border Groups such as LocalZones.
  final pulumi.Input<String?>? ipv6CidrBlockNetworkBorderGroup,

  /// IPAM Pool ID for a IPv6 pool. Conflicts with `assignGeneratedIpv6CidrBlock`.
  final pulumi.Input<String?>? ipv6IpamPoolId,

  /// Netmask length to request from IPAM Pool. Conflicts with `ipv6CidrBlock`. This can be omitted if IPAM pool as a `allocationDefaultNetmaskLength` set. Valid values are from `44` to `60` in increments of 4.
  final pulumi.Input<int?>? ipv6NetmaskLength,

  /// ID of the main route table associated with this VPC. Note that you can change a VPC's main route table by using an `aws.ec2.MainRouteTableAssociation`.
  final pulumi.Input<String?>? mainRouteTableId,

  /// Automated Internet Firewall that inspects traffic between the VPC and its internet gateway or egress-only internet gateway. AWS Network Security Manager manages the firewall. Empty if the VPC doesn't have one. See `networkFirewallAssociation` below.
  final pulumi.Input<List<VpcNetworkFirewallAssociation>?>?
  networkFirewallAssociations,

  /// ID of the AWS account that owns the VPC.
  final pulumi.Input<String?>? ownerId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'assignGeneratedIpv6CidrBlock': ?assignGeneratedIpv6CidrBlock,
      'cidrBlock': ?cidrBlock,
      'defaultNetworkAclId': ?defaultNetworkAclId,
      'defaultRouteTableId': ?defaultRouteTableId,
      'defaultSecurityGroupId': ?defaultSecurityGroupId,
      'dhcpOptionsId': ?dhcpOptionsId,
      'enableDnsHostnames': ?enableDnsHostnames,
      'enableDnsSupport': ?enableDnsSupport,
      'enableNetworkAddressUsageMetrics': ?enableNetworkAddressUsageMetrics,
      'instanceTenancy': ?instanceTenancy,
      'ipv4IpamPoolId': ?ipv4IpamPoolId,
      'ipv4NetmaskLength': ?ipv4NetmaskLength,
      'ipv6AssociationId': ?ipv6AssociationId,
      'ipv6CidrBlock': ?ipv6CidrBlock,
      'ipv6CidrBlockNetworkBorderGroup': ?ipv6CidrBlockNetworkBorderGroup,
      'ipv6IpamPoolId': ?ipv6IpamPoolId,
      'ipv6NetmaskLength': ?ipv6NetmaskLength,
      'mainRouteTableId': ?mainRouteTableId,
      'networkFirewallAssociations':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpcNetworkFirewallAssociation>,
            List<Map<String, dynamic>>
          >(
            networkFirewallAssociations,
            (value) =>
                pulumi.Input.encodeList<
                  VpcNetworkFirewallAssociation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ownerId': ?ownerId,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      assignGeneratedIpv6CidrBlock: pulumi.decodeOptionalInput(
        map['assignGeneratedIpv6CidrBlock'],
        pulumi.decodeBool,
      ),
      cidrBlock: pulumi.decodeOptionalInput(
        map['cidrBlock'],
        pulumi.decodeString,
      ),
      defaultNetworkAclId: pulumi.decodeOptionalInput(
        map['defaultNetworkAclId'],
        pulumi.decodeString,
      ),
      defaultRouteTableId: pulumi.decodeOptionalInput(
        map['defaultRouteTableId'],
        pulumi.decodeString,
      ),
      defaultSecurityGroupId: pulumi.decodeOptionalInput(
        map['defaultSecurityGroupId'],
        pulumi.decodeString,
      ),
      dhcpOptionsId: pulumi.decodeOptionalInput(
        map['dhcpOptionsId'],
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
      ipv6AssociationId: pulumi.decodeOptionalInput(
        map['ipv6AssociationId'],
        pulumi.decodeString,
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
      mainRouteTableId: pulumi.decodeOptionalInput(
        map['mainRouteTableId'],
        pulumi.decodeString,
      ),
      networkFirewallAssociations: pulumi.decodeOptionalInput(
        map['networkFirewallAssociations'],
        (value) => pulumi.decodeObjectList(
          value,
          VpcNetworkFirewallAssociation.fromMap,
        ),
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
