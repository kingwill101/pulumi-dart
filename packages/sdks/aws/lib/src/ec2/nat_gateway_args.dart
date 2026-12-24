// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nat_gateway_availability_zone_address.dart';

/// {@template pulumi_ec2_nat_gateway_nat_gateway_args_doc}
/// The set of arguments for NatGateway.
/// {@endtemplate}
/// {@macro pulumi_ec2_nat_gateway_nat_gateway_args_doc}
class const NatGatewayArgs({
  /// Allocation ID of the Elastic IP address for the NAT Gateway. Required when `connectivityType` is set to `public` and `availabilityMode` is set to `zonal`. When `availabilityMode` is set to `regional`, this must not be set; instead, use the `availabilityZoneAddress` block to specify EIPs for each AZ.
  final pulumi.Input<String?>? allocationId,

  /// Whether to create a zonal (single-AZ) or regional (multi-AZ) NAT gateway. Valid values are `zonal` and `regional`. Defaults to `zonal`.
  final pulumi.Input<String?>? availabilityMode,

  /// Repeatable configuration block for the Elastic IP addresses (EIPs) and availability zones for the regional NAT gateway. When not specified, the regional NAT gateway will automatically expand to new AZs and associate EIPs upon detection of an elastic network interface (auto mode). When specified, auto-expansion is disabled (manual mode). See `availabilityZoneAddress` below for details.
  final pulumi.Input<List<NatGatewayAvailabilityZoneAddress>?>?
  availabilityZoneAddresses,

  /// Connectivity type for the NAT Gateway. Valid values are `private` and `public`. When `availabilityMode` is set to `regional`, this must be set to `public`. Defaults to `public`.
  final pulumi.Input<String?>? connectivityType,

  /// Private IPv4 address to assign to the NAT Gateway. If you don't provide an address, a private IPv4 address will be automatically assigned.
  final pulumi.Input<String?>? privateIp,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of secondary allocation EIP IDs for this NAT Gateway. To remove all secondary allocations an empty list should be specified.
  final pulumi.Input<List<String>?>? secondaryAllocationIds,

  /// Number of secondary private IPv4 addresses you want to assign to the NAT Gateway.
  final pulumi.Input<int?>? secondaryPrivateIpAddressCount,

  /// List of secondary private IPv4 addresses to assign to the NAT Gateway. To remove all secondary private addresses an empty list should be specified.
  final pulumi.Input<List<String>?>? secondaryPrivateIpAddresses,

  /// Subnet ID of the subnet in which to place the NAT Gateway. Required when `availabilityMode` is set to `zonal`. Must not be set when `availabilityMode` is set to `regional`.
  final pulumi.Input<String?>? subnetId,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// VPC ID where this NAT Gateway will be created. Required when `availabilityMode` is set to `regional`.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationId': ?allocationId,
      'availabilityMode': ?availabilityMode,
      'availabilityZoneAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<NatGatewayAvailabilityZoneAddress>,
            List<Map<String, dynamic>>
          >(
            availabilityZoneAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  NatGatewayAvailabilityZoneAddress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'connectivityType': ?connectivityType,
      'privateIp': ?privateIp,
      'region': ?region,
      'secondaryAllocationIds': ?secondaryAllocationIds,
      'secondaryPrivateIpAddressCount': ?secondaryPrivateIpAddressCount,
      'secondaryPrivateIpAddresses': ?secondaryPrivateIpAddresses,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationId: pulumi.decodeOptionalInput(
        map['allocationId'],
        pulumi.decodeString,
      ),
      availabilityMode: pulumi.decodeOptionalInput(
        map['availabilityMode'],
        pulumi.decodeString,
      ),
      availabilityZoneAddresses: pulumi.decodeOptionalInput(
        map['availabilityZoneAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          NatGatewayAvailabilityZoneAddress.fromMap,
        ),
      ),
      connectivityType: pulumi.decodeOptionalInput(
        map['connectivityType'],
        pulumi.decodeString,
      ),
      privateIp: pulumi.decodeOptionalInput(
        map['privateIp'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secondaryAllocationIds: pulumi.decodeOptionalInput(
        map['secondaryAllocationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      secondaryPrivateIpAddressCount: pulumi.decodeOptionalInput(
        map['secondaryPrivateIpAddressCount'],
        pulumi.decodeInt,
      ),
      secondaryPrivateIpAddresses: pulumi.decodeOptionalInput(
        map['secondaryPrivateIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
