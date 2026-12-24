// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_nat_gateway_availability_zone_address.dart';
import 'get_nat_gateway_filter.dart';
import 'get_nat_gateway_regional_nat_gateway_address.dart';

/// Result data returned by getNatGateway.
class const GetNatGatewayResult({
  /// Allocation ID of the Elastic IP address.
  final String? allocationId,

  /// Association ID of the Elastic IP address.
  final String? associationId,

  /// (regional NAT gateways only) Whether AWS automatically manages AZ coverage.
  final String? autoProvisionZones,

  /// (regional NAT gateways only) Whether AWS automatically allocates additional Elastic IP addresses (EIPs) in an AZ when the NAT gateway needs more ports due to increased concurrent connections to a single destination from that AZ.
  final String? autoScalingIps,

  /// Whether a zonal (single-AZ) or regional (multi-AZ) NAT gateway was created.
  final String? availabilityMode,

  /// (regional NAT gateways only) Repeatable configuration block for the Elastic IP addresses (EIPs) and availability zones for the regional NAT gateway.
  final List<GetNatGatewayAvailabilityZoneAddress>? availabilityZoneAddresses,

  /// Connectivity type of the NAT Gateway.
  final String? connectivityType,
  final List<GetNatGatewayFilter>? filters,
  final String? id,

  /// ID of the network interface.
  final String? networkInterfaceId,

  /// (zonal NAT gateways only) Private IP address of the selected NAT Gateway.
  final String? privateIp,

  /// Public IP address.
  final String? publicIp,
  final String? region,

  /// (regional NAT gateways only) Repeatable blocks for information about the IP addresses and network interface associated with the regional NAT gateway.
  final List<GetNatGatewayRegionalNatGatewayAddress>?
  regionalNatGatewayAddresses,

  /// (regional NAT gateways only) ID of the automatically created route table.
  final String? routeTableId,

  /// (zonal NAT gateways only) Secondary allocation EIP IDs for the selected NAT Gateway.
  final List<String>? secondaryAllocationIds,

  /// (zonal NAT gateways only) Number of secondary private IPv4 addresses assigned to the selected NAT Gateway.
  final int? secondaryPrivateIpAddressCount,

  /// (zonal NAT gateways only) Secondary private IPv4 addresses assigned to the selected NAT Gateway.
  final List<String>? secondaryPrivateIpAddresses,
  final String? state,
  final String? subnetId,
  final Map<String, String>? tags,
  final String? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationId': ?allocationId,
      'associationId': ?associationId,
      'autoProvisionZones': ?autoProvisionZones,
      'autoScalingIps': ?autoScalingIps,
      'availabilityMode': ?availabilityMode,
      'availabilityZoneAddresses': ?switch (availabilityZoneAddresses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNatGatewayAvailabilityZoneAddress,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'connectivityType': ?connectivityType,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetNatGatewayFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'networkInterfaceId': ?networkInterfaceId,
      'privateIp': ?privateIp,
      'publicIp': ?publicIp,
      'region': ?region,
      'regionalNatGatewayAddresses': ?switch (regionalNatGatewayAddresses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNatGatewayRegionalNatGatewayAddress,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'routeTableId': ?routeTableId,
      'secondaryAllocationIds': ?secondaryAllocationIds,
      'secondaryPrivateIpAddressCount': ?secondaryPrivateIpAddressCount,
      'secondaryPrivateIpAddresses': ?secondaryPrivateIpAddresses,
      'state': ?state,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationId: pulumi.decodeOptional(
        map['allocationId'],
        pulumi.decodeString,
      ),
      associationId: pulumi.decodeOptional(
        map['associationId'],
        pulumi.decodeString,
      ),
      autoProvisionZones: pulumi.decodeOptional(
        map['autoProvisionZones'],
        pulumi.decodeString,
      ),
      autoScalingIps: pulumi.decodeOptional(
        map['autoScalingIps'],
        pulumi.decodeString,
      ),
      availabilityMode: pulumi.decodeOptional(
        map['availabilityMode'],
        pulumi.decodeString,
      ),
      availabilityZoneAddresses: pulumi.decodeOptional(
        map['availabilityZoneAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNatGatewayAvailabilityZoneAddress.fromMap,
        ),
      ),
      connectivityType: pulumi.decodeOptional(
        map['connectivityType'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetNatGatewayFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      networkInterfaceId: pulumi.decodeOptional(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      privateIp: pulumi.decodeOptional(map['privateIp'], pulumi.decodeString),
      publicIp: pulumi.decodeOptional(map['publicIp'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      regionalNatGatewayAddresses: pulumi.decodeOptional(
        map['regionalNatGatewayAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNatGatewayRegionalNatGatewayAddress.fromMap,
        ),
      ),
      routeTableId: pulumi.decodeOptional(
        map['routeTableId'],
        pulumi.decodeString,
      ),
      secondaryAllocationIds: pulumi.decodeOptional(
        map['secondaryAllocationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      secondaryPrivateIpAddressCount: pulumi.decodeOptional(
        map['secondaryPrivateIpAddressCount'],
        pulumi.decodeInt,
      ),
      secondaryPrivateIpAddresses: pulumi.decodeOptional(
        map['secondaryPrivateIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      subnetId: pulumi.decodeOptional(map['subnetId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
    );
  }
}
