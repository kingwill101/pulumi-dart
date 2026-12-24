// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_vpc_network_firewall_association.dart';

/// Input properties used for looking up and filtering DefaultVpc resources.
class const DefaultVpcState({
  final pulumi.Input<String?>? arn,
  final pulumi.Input<bool?>? assignGeneratedIpv6CidrBlock,

  /// The primary IPv4 CIDR block for the VPC
  final pulumi.Input<String?>? cidrBlock,
  final pulumi.Input<String?>? defaultNetworkAclId,
  final pulumi.Input<String?>? defaultRouteTableId,
  final pulumi.Input<String?>? defaultSecurityGroupId,
  final pulumi.Input<String?>? dhcpOptionsId,
  final pulumi.Input<bool?>? enableDnsHostnames,
  final pulumi.Input<bool?>? enableDnsSupport,
  final pulumi.Input<bool?>? enableNetworkAddressUsageMetrics,
  final pulumi.Input<bool?>? existingDefaultVpc,

  /// Whether destroying the resource deletes the default VPC. Default: `false`
  final pulumi.Input<bool?>? forceDestroy,

  /// The allowed tenancy of instances launched into the VPC
  final pulumi.Input<String?>? instanceTenancy,
  final pulumi.Input<String?>? ipv6AssociationId,
  final pulumi.Input<String?>? ipv6CidrBlock,
  final pulumi.Input<String?>? ipv6CidrBlockNetworkBorderGroup,
  final pulumi.Input<String?>? ipv6IpamPoolId,
  final pulumi.Input<int?>? ipv6NetmaskLength,
  final pulumi.Input<String?>? mainRouteTableId,

  /// Automated Internet Firewall that AWS Network Security Manager manages for the VPC. Empty if the VPC doesn't have one. See `aws.ec2.Vpc` for its attributes.
  final pulumi.Input<List<DefaultVpcNetworkFirewallAssociation>?>?
  networkFirewallAssociations,
  final pulumi.Input<String?>? ownerId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the [provider configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
  final pulumi.Input<String?>? region,
  final pulumi.Input<Map<String, String>?>? tags,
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
      'existingDefaultVpc': ?existingDefaultVpc,
      'forceDestroy': ?forceDestroy,
      'instanceTenancy': ?instanceTenancy,
      'ipv6AssociationId': ?ipv6AssociationId,
      'ipv6CidrBlock': ?ipv6CidrBlock,
      'ipv6CidrBlockNetworkBorderGroup': ?ipv6CidrBlockNetworkBorderGroup,
      'ipv6IpamPoolId': ?ipv6IpamPoolId,
      'ipv6NetmaskLength': ?ipv6NetmaskLength,
      'mainRouteTableId': ?mainRouteTableId,
      'networkFirewallAssociations':
          ?pulumi.Input.mapOptionalInputValue<
            List<DefaultVpcNetworkFirewallAssociation>,
            List<Map<String, dynamic>>
          >(
            networkFirewallAssociations,
            (value) =>
                pulumi.Input.encodeList<
                  DefaultVpcNetworkFirewallAssociation,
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
      existingDefaultVpc: pulumi.decodeOptionalInput(
        map['existingDefaultVpc'],
        pulumi.decodeBool,
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      instanceTenancy: pulumi.decodeOptionalInput(
        map['instanceTenancy'],
        pulumi.decodeString,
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
          DefaultVpcNetworkFirewallAssociation.fromMap,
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
