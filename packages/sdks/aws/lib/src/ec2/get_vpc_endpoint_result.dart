// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpc_endpoint_dns_entry.dart';
import 'get_vpc_endpoint_dns_option.dart';
import 'get_vpc_endpoint_filter.dart';

/// Result data returned by getVpcEndpoint.
class const GetVpcEndpointResult({
  /// ARN of the VPC endpoint.
  final String? arn,

  /// List of CIDR blocks for the exposed AWS service. Applicable for endpoints of type `Gateway`.
  final List<String>? cidrBlocks,

  /// DNS entries for the VPC Endpoint. Applicable for endpoints of type `Interface`. DNS entry blocks are documented below.
  final List<GetVpcEndpointDnsEntry>? dnsEntries,

  /// DNS options for the VPC Endpoint. DNS options blocks are documented below.
  final List<GetVpcEndpointDnsOption>? dnsOptions,
  final List<GetVpcEndpointFilter>? filters,
  final String? id,

  /// IP address type for the VPC Endpoint.
  final String? ipAddressType,

  /// One or more network interfaces for the VPC Endpoint. Applicable for endpoints of type `Interface`.
  final List<String>? networkInterfaceIds,

  /// ID of the AWS account that owns the VPC endpoint.
  final String? ownerId,

  /// Policy document associated with the VPC Endpoint. Applicable for endpoints of type `Gateway`.
  final String? policy,

  /// Prefix list ID of the exposed AWS service. Applicable for endpoints of type `Gateway`.
  final String? prefixListId,

  /// Whether or not the VPC is associated with a private hosted zone - `true` or `false`. Applicable for endpoints of type `Interface`.
  final bool? privateDnsEnabled,
  final String? region,

  /// Whether or not the VPC Endpoint is being managed by its service - `true` or `false`.
  final bool? requesterManaged,

  /// One or more route tables associated with the VPC Endpoint. Applicable for endpoints of type `Gateway`.
  final List<String>? routeTableIds,

  /// One or more security groups associated with the network interfaces. Applicable for endpoints of type `Interface`.
  final List<String>? securityGroupIds,
  final String? serviceName,
  final String? serviceRegion,
  final String? state,

  /// One or more subnets in which the VPC Endpoint is located. Applicable for endpoints of type `Interface`.
  final List<String>? subnetIds,
  final Map<String, String>? tags,
  final String? vpcEndpointType,
  final String? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'cidrBlocks': ?cidrBlocks,
      'dnsEntries': ?switch (dnsEntries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVpcEndpointDnsEntry, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'dnsOptions': ?switch (dnsOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpcEndpointDnsOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVpcEndpointFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'ipAddressType': ?ipAddressType,
      'networkInterfaceIds': ?networkInterfaceIds,
      'ownerId': ?ownerId,
      'policy': ?policy,
      'prefixListId': ?prefixListId,
      'privateDnsEnabled': ?privateDnsEnabled,
      'region': ?region,
      'requesterManaged': ?requesterManaged,
      'routeTableIds': ?routeTableIds,
      'securityGroupIds': ?securityGroupIds,
      'serviceName': ?serviceName,
      'serviceRegion': ?serviceRegion,
      'state': ?state,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'vpcEndpointType': ?vpcEndpointType,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      cidrBlocks: pulumi.decodeOptional(
        map['cidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dnsEntries: pulumi.decodeOptional(
        map['dnsEntries'],
        (value) =>
            pulumi.decodeObjectList(value, GetVpcEndpointDnsEntry.fromMap),
      ),
      dnsOptions: pulumi.decodeOptional(
        map['dnsOptions'],
        (value) =>
            pulumi.decodeObjectList(value, GetVpcEndpointDnsOption.fromMap),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetVpcEndpointFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipAddressType: pulumi.decodeOptional(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      networkInterfaceIds: pulumi.decodeOptional(
        map['networkInterfaceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      policy: pulumi.decodeOptional(map['policy'], pulumi.decodeString),
      prefixListId: pulumi.decodeOptional(
        map['prefixListId'],
        pulumi.decodeString,
      ),
      privateDnsEnabled: pulumi.decodeOptional(
        map['privateDnsEnabled'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      requesterManaged: pulumi.decodeOptional(
        map['requesterManaged'],
        pulumi.decodeBool,
      ),
      routeTableIds: pulumi.decodeOptional(
        map['routeTableIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securityGroupIds: pulumi.decodeOptional(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceName: pulumi.decodeOptional(
        map['serviceName'],
        pulumi.decodeString,
      ),
      serviceRegion: pulumi.decodeOptional(
        map['serviceRegion'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      subnetIds: pulumi.decodeOptional(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcEndpointType: pulumi.decodeOptional(
        map['vpcEndpointType'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
    );
  }
}
