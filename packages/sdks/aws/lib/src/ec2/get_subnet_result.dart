// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_subnet_filter.dart';

/// Result data returned by getSubnet.
class const GetSubnetResult({
  /// ARN of the subnet.
  final String? arn,

  /// Whether an IPv6 address is assigned on creation.
  final bool? assignIpv6AddressOnCreation,
  final String? availabilityZone,
  final String? availabilityZoneId,

  /// Available IP addresses of the subnet.
  final int? availableIpAddressCount,
  final String? cidrBlock,

  /// Identifier of customer owned IPv4 address pool.
  final String? customerOwnedIpv4Pool,
  final bool? defaultForAz,

  /// Whether DNS queries made to the Amazon-provided DNS Resolver in this subnet return synthetic IPv6 addresses for IPv4-only destinations.
  final bool? enableDns64,

  /// Indicates the device position for local network interfaces in this subnet. For example, 1 indicates local network interfaces in this subnet are the secondary network interface (eth1). A local network interface cannot be the primary network interface (eth0).
  final int? enableLniAtDeviceIndex,

  /// Indicates whether to respond to DNS queries for instance hostnames with DNS A records.
  final bool? enableResourceNameDnsARecordOnLaunch,

  /// Indicates whether to respond to DNS queries for instance hostnames with DNS AAAA records.
  final bool? enableResourceNameDnsAaaaRecordOnLaunch,
  final List<GetSubnetFilter>? filters,
  final String? id,
  final String? ipv6CidrBlock,

  /// Association ID of the IPv6 CIDR block.
  final String? ipv6CidrBlockAssociationId,

  /// Whether this is an IPv6-only subnet.
  final bool? ipv6Native,

  /// Whether customer owned IP addresses are assigned on network interface creation.
  final bool? mapCustomerOwnedIpOnLaunch,

  /// Whether public IP addresses are assigned on instance launch.
  final bool? mapPublicIpOnLaunch,

  /// Internet connectivity that the Automated Internet Firewall applies to the subnet: `az-unsupported`, `bidirectional`, `exclude`, `flexible` or `outbound-only`. Only set if the subnet's VPC has a firewall.
  final String? networkFirewallConnectivityType,

  /// ARN of the Outpost.
  final String? outpostArn,

  /// ID of the AWS account that owns the subnet.
  final String? ownerId,

  /// The type of hostnames assigned to instances in the subnet at launch.
  final String? privateDnsHostnameTypeOnLaunch,
  final String? region,
  final String? state,
  final Map<String, String>? tags,
  final String? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'assignIpv6AddressOnCreation': ?assignIpv6AddressOnCreation,
      'availabilityZone': ?availabilityZone,
      'availabilityZoneId': ?availabilityZoneId,
      'availableIpAddressCount': ?availableIpAddressCount,
      'cidrBlock': ?cidrBlock,
      'customerOwnedIpv4Pool': ?customerOwnedIpv4Pool,
      'defaultForAz': ?defaultForAz,
      'enableDns64': ?enableDns64,
      'enableLniAtDeviceIndex': ?enableLniAtDeviceIndex,
      'enableResourceNameDnsARecordOnLaunch':
          ?enableResourceNameDnsARecordOnLaunch,
      'enableResourceNameDnsAaaaRecordOnLaunch':
          ?enableResourceNameDnsAaaaRecordOnLaunch,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSubnetFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'ipv6CidrBlock': ?ipv6CidrBlock,
      'ipv6CidrBlockAssociationId': ?ipv6CidrBlockAssociationId,
      'ipv6Native': ?ipv6Native,
      'mapCustomerOwnedIpOnLaunch': ?mapCustomerOwnedIpOnLaunch,
      'mapPublicIpOnLaunch': ?mapPublicIpOnLaunch,
      'networkFirewallConnectivityType': ?networkFirewallConnectivityType,
      'outpostArn': ?outpostArn,
      'ownerId': ?ownerId,
      'privateDnsHostnameTypeOnLaunch': ?privateDnsHostnameTypeOnLaunch,
      'region': ?region,
      'state': ?state,
      'tags': ?tags,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      assignIpv6AddressOnCreation: pulumi.decodeOptional(
        map['assignIpv6AddressOnCreation'],
        pulumi.decodeBool,
      ),
      availabilityZone: pulumi.decodeOptional(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneId: pulumi.decodeOptional(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      availableIpAddressCount: pulumi.decodeOptional(
        map['availableIpAddressCount'],
        pulumi.decodeInt,
      ),
      cidrBlock: pulumi.decodeOptional(map['cidrBlock'], pulumi.decodeString),
      customerOwnedIpv4Pool: pulumi.decodeOptional(
        map['customerOwnedIpv4Pool'],
        pulumi.decodeString,
      ),
      defaultForAz: pulumi.decodeOptional(
        map['defaultForAz'],
        pulumi.decodeBool,
      ),
      enableDns64: pulumi.decodeOptional(map['enableDns64'], pulumi.decodeBool),
      enableLniAtDeviceIndex: pulumi.decodeOptional(
        map['enableLniAtDeviceIndex'],
        pulumi.decodeInt,
      ),
      enableResourceNameDnsARecordOnLaunch: pulumi.decodeOptional(
        map['enableResourceNameDnsARecordOnLaunch'],
        pulumi.decodeBool,
      ),
      enableResourceNameDnsAaaaRecordOnLaunch: pulumi.decodeOptional(
        map['enableResourceNameDnsAaaaRecordOnLaunch'],
        pulumi.decodeBool,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetSubnetFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipv6CidrBlock: pulumi.decodeOptional(
        map['ipv6CidrBlock'],
        pulumi.decodeString,
      ),
      ipv6CidrBlockAssociationId: pulumi.decodeOptional(
        map['ipv6CidrBlockAssociationId'],
        pulumi.decodeString,
      ),
      ipv6Native: pulumi.decodeOptional(map['ipv6Native'], pulumi.decodeBool),
      mapCustomerOwnedIpOnLaunch: pulumi.decodeOptional(
        map['mapCustomerOwnedIpOnLaunch'],
        pulumi.decodeBool,
      ),
      mapPublicIpOnLaunch: pulumi.decodeOptional(
        map['mapPublicIpOnLaunch'],
        pulumi.decodeBool,
      ),
      networkFirewallConnectivityType: pulumi.decodeOptional(
        map['networkFirewallConnectivityType'],
        pulumi.decodeString,
      ),
      outpostArn: pulumi.decodeOptional(map['outpostArn'], pulumi.decodeString),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      privateDnsHostnameTypeOnLaunch: pulumi.decodeOptional(
        map['privateDnsHostnameTypeOnLaunch'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
    );
  }
}
