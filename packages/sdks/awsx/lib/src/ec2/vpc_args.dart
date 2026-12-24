// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nat_gateway_configuration.dart';
import 'subnet_allocation_strategy.dart';
import 'subnet_name_tag_strategy.dart';
import 'subnet_spec.dart';
import 'vpc_endpoint_spec.dart';
import 'vpc_endpoint_strategy.dart';

/// {@template pulumi_ec2_vpc_args_doc}
/// The set of arguments for Vpc.
/// {@endtemplate}
/// {@macro pulumi_ec2_vpc_args_doc}
class const VpcArgs({
  /// Requests an Amazon-provided IPv6 CIDR block with a /56 prefix length for the VPC. You cannot specify the range of IP addresses, or the size of the CIDR block. Default is `false`. Conflicts with `ipv6IpamPoolId`.
  final pulumi.Input<bool?>? assignGeneratedIpv6CidrBlock,

  /// The netmask for each available zone to be aligned to. This is optional, the default value is inferred based on an even distribution of available space from the VPC's CIDR block after being divided evenly by the number of availability zones.
  final pulumi.Input<int?>? availabilityZoneCidrMask,

  /// A list of availability zone names to which the subnets defined in subnetSpecs will be deployed. Optional, defaults to the first 3 AZs in the current region.
  final pulumi.Input<List<String>?>? availabilityZoneNames,

  /// The CIDR block for the VPC. Optional. Defaults to 10.0.0.0/16.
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

  /// Configuration for NAT Gateways. Optional. If private and public subnets are both specified, defaults to one gateway per availability zone. Otherwise, no gateways will be created.
  final pulumi.Input<NatGatewayConfiguration?>? natGateways,

  /// A number of availability zones to which the subnets defined in subnetSpecs will be deployed. Optional, defaults to the first 3 AZs in the current region.
  final pulumi.Input<int?>? numberOfAvailabilityZones,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Controls the AWS `Name` tags applied to generated subnets and their associated route tables. Pulumi logical resource names and URNs are unchanged. Optional; defaults to `Legacy`.
  final pulumi.Input<SubnetNameTagStrategy?>? subnetNameTagStrategy,

  /// A list of subnet specs that should be deployed to each AZ specified in availabilityZoneNames. Optional. Defaults to a (smaller) public subnet and a (larger) private subnet based on the size of the CIDR block for the VPC. Private subnets are allocated CIDR block ranges first, followed by Public subnets, and Isolated subnets are allocated last.
  final pulumi.Input<List<SubnetSpec>?>? subnetSpecs,

  /// The strategy to use when allocating subnets for the VPC. Optional. Defaults to `Legacy`.
  final pulumi.Input<SubnetAllocationStrategy?>? subnetStrategy,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A list of VPC Endpoints specs to be deployed as part of the VPC
  final pulumi.Input<List<VpcEndpointSpec>?>? vpcEndpointSpecs,

  /// The strategy to use when applying VPC endpoint specs. Optional. Defaults to `Legacy`.
  final pulumi.Input<VpcEndpointStrategy?>? vpcEndpointStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignGeneratedIpv6CidrBlock': ?assignGeneratedIpv6CidrBlock,
      'availabilityZoneCidrMask': ?availabilityZoneCidrMask,
      'availabilityZoneNames': ?availabilityZoneNames,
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
      'natGateways':
          ?pulumi.Input.mapOptionalInputValue<
            NatGatewayConfiguration,
            Map<String, dynamic>
          >(natGateways, (value) => value.toMap()),
      'numberOfAvailabilityZones': ?numberOfAvailabilityZones,
      'region': ?region,
      'subnetNameTagStrategy':
          ?pulumi.Input.mapOptionalInputValue<SubnetNameTagStrategy, String>(
            subnetNameTagStrategy,
            (value) => value.wireValue,
          ),
      'subnetSpecs':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubnetSpec>,
            List<Map<String, dynamic>>
          >(
            subnetSpecs,
            (value) =>
                pulumi.Input.encodeList<SubnetSpec, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'subnetStrategy':
          ?pulumi.Input.mapOptionalInputValue<SubnetAllocationStrategy, String>(
            subnetStrategy,
            (value) => value.wireValue,
          ),
      'tags': ?tags,
      'vpcEndpointSpecs':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpcEndpointSpec>,
            List<Map<String, dynamic>>
          >(
            vpcEndpointSpecs,
            (value) =>
                pulumi.Input.encodeList<VpcEndpointSpec, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'vpcEndpointStrategy':
          ?pulumi.Input.mapOptionalInputValue<VpcEndpointStrategy, String>(
            vpcEndpointStrategy,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignGeneratedIpv6CidrBlock: pulumi.decodeOptionalInput(
        map['assignGeneratedIpv6CidrBlock'],
        pulumi.decodeBool,
      ),
      availabilityZoneCidrMask: pulumi.decodeOptionalInput(
        map['availabilityZoneCidrMask'],
        pulumi.decodeInt,
      ),
      availabilityZoneNames: pulumi.decodeOptionalInput(
        map['availabilityZoneNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
      natGateways: pulumi.decodeOptionalObjectInput(
        map['natGateways'],
        NatGatewayConfiguration.fromMap,
      ),
      numberOfAvailabilityZones: pulumi.decodeOptionalInput(
        map['numberOfAvailabilityZones'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      subnetNameTagStrategy: pulumi.decodeEnumOptionalInput(
        map['subnetNameTagStrategy'],
        SubnetNameTagStrategy.fromValue,
      ),
      subnetSpecs: pulumi.decodeOptionalInput(
        map['subnetSpecs'],
        (value) => pulumi.decodeObjectList(value, SubnetSpec.fromMap),
      ),
      subnetStrategy: pulumi.decodeEnumOptionalInput(
        map['subnetStrategy'],
        SubnetAllocationStrategy.fromValue,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcEndpointSpecs: pulumi.decodeOptionalInput(
        map['vpcEndpointSpecs'],
        (value) => pulumi.decodeObjectList(value, VpcEndpointSpec.fromMap),
      ),
      vpcEndpointStrategy: pulumi.decodeEnumOptionalInput(
        map['vpcEndpointStrategy'],
        VpcEndpointStrategy.fromValue,
      ),
    );
  }
}
