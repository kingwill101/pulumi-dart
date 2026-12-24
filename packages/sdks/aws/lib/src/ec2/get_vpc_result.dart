// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpc_cidr_block_association.dart';
import 'get_vpc_filter.dart';
import 'get_vpc_ipv6_cidr_block_association.dart';
import 'get_vpc_network_firewall_association.dart';

/// Result data returned by getVpc.
class const GetVpcResult({
  /// ARN of VPC.
  final String? arn,

  /// CIDR block for the association.
  final String? cidrBlock,

  /// Information about the IPv4 CIDR blocks associated with the VPC. See `cidrBlockAssociations` Block below.
  final List<GetVpcCidrBlockAssociation>? cidrBlockAssociations,
  final bool? default_,
  final String? dhcpOptionsId,

  /// Whether the VPC has DNS hostname support.
  final bool? enableDnsHostnames,

  /// Whether the VPC has DNS support.
  final bool? enableDnsSupport,

  /// Whether Network Address Usage metrics are enabled for your VPC.
  final bool? enableNetworkAddressUsageMetrics,
  final List<GetVpcFilter>? filters,
  final String? id,

  /// Allowed tenancy of instances launched into the selected VPC. May be any of `"default"`, `"dedicated"`, or `"host"`.
  final String? instanceTenancy,

  /// (**Deprecated** use `ipv6CidrBlockAssociations` instead) Association ID for the IPv6 CIDR block.
  final String? ipv6AssociationId,

  /// IPv6 CIDR block for the association.
  final String? ipv6CidrBlock,

  /// Information about the IPv6 CIDR blocks associated with the VPC. See `ipv6CidrBlockAssociations` Block below.
  final List<GetVpcIpv6CidrBlockAssociation>? ipv6CidrBlockAssociations,

  /// ID of the main route table associated with this VPC.
  final String? mainRouteTableId,

  /// Automated Internet Firewall that AWS Network Security Manager manages for the VPC. Empty if the VPC doesn't have one.
  final List<GetVpcNetworkFirewallAssociation>? networkFirewallAssociations,

  /// ID of the AWS account that owns the VPC.
  final String? ownerId,
  final String? region,

  /// State of the association.
  final String? state,
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'cidrBlock': ?cidrBlock,
      'cidrBlockAssociations': ?switch (cidrBlockAssociations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpcCidrBlockAssociation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'default': ?default_,
      'dhcpOptionsId': ?dhcpOptionsId,
      'enableDnsHostnames': ?enableDnsHostnames,
      'enableDnsSupport': ?enableDnsSupport,
      'enableNetworkAddressUsageMetrics': ?enableNetworkAddressUsageMetrics,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVpcFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'instanceTenancy': ?instanceTenancy,
      'ipv6AssociationId': ?ipv6AssociationId,
      'ipv6CidrBlock': ?ipv6CidrBlock,
      'ipv6CidrBlockAssociations': ?switch (ipv6CidrBlockAssociations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpcIpv6CidrBlockAssociation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'mainRouteTableId': ?mainRouteTableId,
      'networkFirewallAssociations': ?switch (networkFirewallAssociations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpcNetworkFirewallAssociation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ownerId': ?ownerId,
      'region': ?region,
      'state': ?state,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      cidrBlock: pulumi.decodeOptional(map['cidrBlock'], pulumi.decodeString),
      cidrBlockAssociations: pulumi.decodeOptional(
        map['cidrBlockAssociations'],
        (value) =>
            pulumi.decodeObjectList(value, GetVpcCidrBlockAssociation.fromMap),
      ),
      default_: pulumi.decodeOptional(map['default'], pulumi.decodeBool),
      dhcpOptionsId: pulumi.decodeOptional(
        map['dhcpOptionsId'],
        pulumi.decodeString,
      ),
      enableDnsHostnames: pulumi.decodeOptional(
        map['enableDnsHostnames'],
        pulumi.decodeBool,
      ),
      enableDnsSupport: pulumi.decodeOptional(
        map['enableDnsSupport'],
        pulumi.decodeBool,
      ),
      enableNetworkAddressUsageMetrics: pulumi.decodeOptional(
        map['enableNetworkAddressUsageMetrics'],
        pulumi.decodeBool,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetVpcFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceTenancy: pulumi.decodeOptional(
        map['instanceTenancy'],
        pulumi.decodeString,
      ),
      ipv6AssociationId: pulumi.decodeOptional(
        map['ipv6AssociationId'],
        pulumi.decodeString,
      ),
      ipv6CidrBlock: pulumi.decodeOptional(
        map['ipv6CidrBlock'],
        pulumi.decodeString,
      ),
      ipv6CidrBlockAssociations: pulumi.decodeOptional(
        map['ipv6CidrBlockAssociations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpcIpv6CidrBlockAssociation.fromMap,
        ),
      ),
      mainRouteTableId: pulumi.decodeOptional(
        map['mainRouteTableId'],
        pulumi.decodeString,
      ),
      networkFirewallAssociations: pulumi.decodeOptional(
        map['networkFirewallAssociations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpcNetworkFirewallAssociation.fromMap,
        ),
      ),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
