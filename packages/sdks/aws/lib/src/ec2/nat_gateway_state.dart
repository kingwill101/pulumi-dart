// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nat_gateway_availability_zone_address.dart';
import 'nat_gateway_regional_nat_gateway_address.dart';

/// Input properties used for looking up and filtering NatGateway resources.
class const NatGatewayState({
  /// Allocation ID of the Elastic IP address for the NAT Gateway. Required when `connectivityType` is set to `public` and `availabilityMode` is set to `zonal`. When `availabilityMode` is set to `regional`, this must not be set; instead, use the `availabilityZoneAddress` block to specify EIPs for each AZ.
  final pulumi.Input<String?>? allocationId,

  /// Association ID of the Elastic IP address.
  final pulumi.Input<String?>? associationId,

  /// (regional NAT gateways only) Whether AWS automatically manages AZ coverage.
  final pulumi.Input<String?>? autoProvisionZones,

  /// (regional NAT gateways only) Whether AWS automatically allocates additional Elastic IP addresses (EIPs) in an AZ when the NAT gateway needs more ports due to increased concurrent connections to a single destination from that AZ.
  final pulumi.Input<String?>? autoScalingIps,

  /// Whether to create a zonal (single-AZ) or regional (multi-AZ) NAT gateway. Valid values are `zonal` and `regional`. Defaults to `zonal`.
  final pulumi.Input<String?>? availabilityMode,

  /// Repeatable configuration block for the Elastic IP addresses (EIPs) and availability zones for the regional NAT gateway. When not specified, the regional NAT gateway will automatically expand to new AZs and associate EIPs upon detection of an elastic network interface (auto mode). When specified, auto-expansion is disabled (manual mode). See `availabilityZoneAddress` below for details.
  final pulumi.Input<List<NatGatewayAvailabilityZoneAddress>?>?
  availabilityZoneAddresses,

  /// Connectivity type for the NAT Gateway. Valid values are `private` and `public`. When `availabilityMode` is set to `regional`, this must be set to `public`. Defaults to `public`.
  final pulumi.Input<String?>? connectivityType,

  /// ID of the network interface.
  final pulumi.Input<String?>? networkInterfaceId,

  /// Private IPv4 address to assign to the NAT Gateway. If you don't provide an address, a private IPv4 address will be automatically assigned.
  final pulumi.Input<String?>? privateIp,

  /// Public IP address.
  final pulumi.Input<String?>? publicIp,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// (regional NAT gateways only) Repeatable blocks for information about the IP addresses and network interface associated with the regional NAT gateway.
  final pulumi.Input<List<NatGatewayRegionalNatGatewayAddress>?>?
  regionalNatGatewayAddresses,

  /// (regional NAT gateways only) Internal attribute used to trigger recreation when the regional NAT gateway switches between auto and manual mode.
  final pulumi.Input<String?>? regionalNatGatewayAutoMode,

  /// (regional NAT gateways only) ID of the automatically created route table.
  final pulumi.Input<String?>? routeTableId,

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

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// VPC ID where this NAT Gateway will be created. Required when `availabilityMode` is set to `regional`.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationId': ?allocationId,
      'associationId': ?associationId,
      'autoProvisionZones': ?autoProvisionZones,
      'autoScalingIps': ?autoScalingIps,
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
      'networkInterfaceId': ?networkInterfaceId,
      'privateIp': ?privateIp,
      'publicIp': ?publicIp,
      'region': ?region,
      'regionalNatGatewayAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<NatGatewayRegionalNatGatewayAddress>,
            List<Map<String, dynamic>>
          >(
            regionalNatGatewayAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  NatGatewayRegionalNatGatewayAddress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'regionalNatGatewayAutoMode': ?regionalNatGatewayAutoMode,
      'routeTableId': ?routeTableId,
      'secondaryAllocationIds': ?secondaryAllocationIds,
      'secondaryPrivateIpAddressCount': ?secondaryPrivateIpAddressCount,
      'secondaryPrivateIpAddresses': ?secondaryPrivateIpAddresses,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationId: pulumi.decodeOptionalInput(
        map['allocationId'],
        pulumi.decodeString,
      ),
      associationId: pulumi.decodeOptionalInput(
        map['associationId'],
        pulumi.decodeString,
      ),
      autoProvisionZones: pulumi.decodeOptionalInput(
        map['autoProvisionZones'],
        pulumi.decodeString,
      ),
      autoScalingIps: pulumi.decodeOptionalInput(
        map['autoScalingIps'],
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
      networkInterfaceId: pulumi.decodeOptionalInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      privateIp: pulumi.decodeOptionalInput(
        map['privateIp'],
        pulumi.decodeString,
      ),
      publicIp: pulumi.decodeOptionalInput(
        map['publicIp'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      regionalNatGatewayAddresses: pulumi.decodeOptionalInput(
        map['regionalNatGatewayAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          NatGatewayRegionalNatGatewayAddress.fromMap,
        ),
      ),
      regionalNatGatewayAutoMode: pulumi.decodeOptionalInput(
        map['regionalNatGatewayAutoMode'],
        pulumi.decodeString,
      ),
      routeTableId: pulumi.decodeOptionalInput(
        map['routeTableId'],
        pulumi.decodeString,
      ),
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
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
