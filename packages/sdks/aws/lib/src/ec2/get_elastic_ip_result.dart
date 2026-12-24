// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_elastic_ip_filter.dart';

/// Result data returned by getElasticIp.
class const GetElasticIpResult({
  final String? arn,

  /// ID representing the association of the address with an instance in a VPC.
  final String? associationId,

  /// Carrier IP address.
  final String? carrierIp,

  /// Customer Owned IP.
  final String? customerOwnedIp,

  /// The ID of a Customer Owned IP Pool. For more on customer owned IP addressed check out [Customer-owned IP addresses guide](https://docs.aws.amazon.com/outposts/latest/userguide/outposts-networking-components.html#ip-addressing)
  final String? customerOwnedIpv4Pool,

  /// Whether the address is for use in EC2-Classic (`standard`) or in a VPC (`vpc`).
  final String? domain,
  final List<GetElasticIpFilter>? filters,

  /// If VPC Elastic IP, the allocation identifier. If EC2-Classic Elastic IP, the public IP address.
  final String? id,

  /// ID of the instance that the address is associated with (if any).
  final String? instanceId,

  /// The ID of an IPAM pool which has an Amazon-provided or BYOIP public IPv4 CIDR provisioned to it.
  final String? ipamPoolId,

  /// The ID of the network interface.
  final String? networkInterfaceId,

  /// The ID of the AWS account that owns the network interface.
  final String? networkInterfaceOwnerId,

  /// Private DNS associated with the Elastic IP address.
  final String? privateDns,

  /// Private IP address associated with the Elastic IP address.
  final String? privateIp,

  /// The DNS pointer (PTR) record for the IP address.
  final String? ptrRecord,

  /// Public DNS associated with the Elastic IP address.
  final String? publicDns,

  /// Public IP address of Elastic IP.
  final String? publicIp,

  /// ID of an address pool.
  final String? publicIpv4Pool,
  final String? region,

  /// Key-value map of tags associated with Elastic IP.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'associationId': ?associationId,
      'carrierIp': ?carrierIp,
      'customerOwnedIp': ?customerOwnedIp,
      'customerOwnedIpv4Pool': ?customerOwnedIpv4Pool,
      'domain': ?domain,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetElasticIpFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'instanceId': ?instanceId,
      'ipamPoolId': ?ipamPoolId,
      'networkInterfaceId': ?networkInterfaceId,
      'networkInterfaceOwnerId': ?networkInterfaceOwnerId,
      'privateDns': ?privateDns,
      'privateIp': ?privateIp,
      'ptrRecord': ?ptrRecord,
      'publicDns': ?publicDns,
      'publicIp': ?publicIp,
      'publicIpv4Pool': ?publicIpv4Pool,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      associationId: pulumi.decodeOptional(
        map['associationId'],
        pulumi.decodeString,
      ),
      carrierIp: pulumi.decodeOptional(map['carrierIp'], pulumi.decodeString),
      customerOwnedIp: pulumi.decodeOptional(
        map['customerOwnedIp'],
        pulumi.decodeString,
      ),
      customerOwnedIpv4Pool: pulumi.decodeOptional(
        map['customerOwnedIpv4Pool'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetElasticIpFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceId: pulumi.decodeOptional(map['instanceId'], pulumi.decodeString),
      ipamPoolId: pulumi.decodeOptional(map['ipamPoolId'], pulumi.decodeString),
      networkInterfaceId: pulumi.decodeOptional(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      networkInterfaceOwnerId: pulumi.decodeOptional(
        map['networkInterfaceOwnerId'],
        pulumi.decodeString,
      ),
      privateDns: pulumi.decodeOptional(map['privateDns'], pulumi.decodeString),
      privateIp: pulumi.decodeOptional(map['privateIp'], pulumi.decodeString),
      ptrRecord: pulumi.decodeOptional(map['ptrRecord'], pulumi.decodeString),
      publicDns: pulumi.decodeOptional(map['publicDns'], pulumi.decodeString),
      publicIp: pulumi.decodeOptional(map['publicIp'], pulumi.decodeString),
      publicIpv4Pool: pulumi.decodeOptional(
        map['publicIpv4Pool'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
