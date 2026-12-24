// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_default_vpc_default_vpc_args_doc}
/// The set of arguments for DefaultVpc.
/// {@endtemplate}
/// {@macro pulumi_ec2_default_vpc_default_vpc_args_doc}
class const DefaultVpcArgs({
  final pulumi.Input<bool?>? assignGeneratedIpv6CidrBlock,
  final pulumi.Input<bool?>? enableDnsHostnames,
  final pulumi.Input<bool?>? enableDnsSupport,
  final pulumi.Input<bool?>? enableNetworkAddressUsageMetrics,

  /// Whether destroying the resource deletes the default VPC. Default: `false`
  final pulumi.Input<bool?>? forceDestroy,
  final pulumi.Input<String?>? ipv6CidrBlock,
  final pulumi.Input<String?>? ipv6CidrBlockNetworkBorderGroup,
  final pulumi.Input<String?>? ipv6IpamPoolId,
  final pulumi.Input<int?>? ipv6NetmaskLength,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the [provider configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
  final pulumi.Input<String?>? region,
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignGeneratedIpv6CidrBlock': ?assignGeneratedIpv6CidrBlock,
      'enableDnsHostnames': ?enableDnsHostnames,
      'enableDnsSupport': ?enableDnsSupport,
      'enableNetworkAddressUsageMetrics': ?enableNetworkAddressUsageMetrics,
      'forceDestroy': ?forceDestroy,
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
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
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
