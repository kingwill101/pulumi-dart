// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VpcIpv6CidrBlockAssociation resources.
class const VpcIpv6CidrBlockAssociationState({
  /// Whether to request an Amazon-provided IPv6 CIDR block with a /56 prefix length for the VPC. You cannot specify the range of IPv6 addresses, or the size of the CIDR block. Default is `false`. Conflicts with `ipv6IpamPoolId`, `ipv6Pool`, `ipv6CidrBlock` and `ipv6NetmaskLength`.
  final pulumi.Input<bool?>? assignGeneratedIpv6CidrBlock,

  /// Source that allocated the IP address space. Values: `amazon`, `byoip`, `none`.
  final pulumi.Input<String?>? ipSource,

  /// Public IPv6 addresses are those advertised on the internet from AWS. Private IP addresses are not and cannot be advertised on the internet from AWS. Values: `public`, `private`.
  final pulumi.Input<String?>? ipv6AddressAttribute,

  /// IPv6 CIDR block for the VPC. CIDR can be explicitly set or it can be derived from IPAM using `ipv6NetmaskLength`. This parameter is required if `ipv6NetmaskLength` is not set and the IPAM pool does not have `allocationDefaultNetmask` set. Conflicts with `assignGeneratedIpv6CidrBlock`.
  final pulumi.Input<String?>? ipv6CidrBlock,

  /// ID of an IPv6 IPAM pool you want to use for allocating this VPC's CIDR. IPAM is a VPC feature that you can use to automate your IP address management workflows including assigning, tracking, troubleshooting, and auditing IP addresses across AWS Regions and accounts. Conflict with `assignGeneratedIpv6CidrBlock` and `ipv6Pool`.
  final pulumi.Input<String?>? ipv6IpamPoolId,

  /// Netmask length of the IPv6 CIDR you want to allocate to this VPC. Requires specifying a `ipv6IpamPoolId`. This parameter is optional if the IPAM pool has `allocationDefaultNetmask` set, otherwise it or `ipv6CidrBlock` are required. Conflicts with `ipv6CidrBlock`.
  final pulumi.Input<int?>? ipv6NetmaskLength,

  /// ID of an IPv6 address pool from which to allocate the IPv6 CIDR block. Conflicts with `assignGeneratedIpv6CidrBlock` and `ipv6IpamPoolId`.
  final pulumi.Input<String?>? ipv6Pool,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the VPC to make the association with.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignGeneratedIpv6CidrBlock': ?assignGeneratedIpv6CidrBlock,
      'ipSource': ?ipSource,
      'ipv6AddressAttribute': ?ipv6AddressAttribute,
      'ipv6CidrBlock': ?ipv6CidrBlock,
      'ipv6IpamPoolId': ?ipv6IpamPoolId,
      'ipv6NetmaskLength': ?ipv6NetmaskLength,
      'ipv6Pool': ?ipv6Pool,
      'region': ?region,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignGeneratedIpv6CidrBlock: pulumi.decodeOptionalInput(
        map['assignGeneratedIpv6CidrBlock'],
        pulumi.decodeBool,
      ),
      ipSource: pulumi.decodeOptionalInput(
        map['ipSource'],
        pulumi.decodeString,
      ),
      ipv6AddressAttribute: pulumi.decodeOptionalInput(
        map['ipv6AddressAttribute'],
        pulumi.decodeString,
      ),
      ipv6CidrBlock: pulumi.decodeOptionalInput(
        map['ipv6CidrBlock'],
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
      ipv6Pool: pulumi.decodeOptionalInput(
        map['ipv6Pool'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
