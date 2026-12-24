// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpc_attachment_filter.dart';

/// Result data returned by getVpcAttachment.
class const GetVpcAttachmentResult({
  /// Whether Appliance Mode support is enabled.
  final String? applianceModeSupport,

  /// ARN of the attachment.
  final String? arn,

  /// Whether DNS support is enabled.
  final String? dnsSupport,
  final List<GetVpcAttachmentFilter>? filters,

  /// EC2 Transit Gateway VPC Attachment identifier
  final String? id,

  /// Whether IPv6 support is enabled.
  final String? ipv6Support,
  final String? region,

  /// Whether Security Group Referencing Support is enabled.
  final String? securityGroupReferencingSupport,

  /// Identifiers of EC2 Subnets.
  final List<String>? subnetIds,

  /// Key-value tags for the EC2 Transit Gateway VPC Attachment
  final Map<String, String>? tags,

  /// EC2 Transit Gateway identifier
  final String? transitGatewayId,

  /// Identifier of EC2 VPC.
  final String? vpcId,

  /// Identifier of the AWS account that owns the EC2 VPC.
  final String? vpcOwnerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applianceModeSupport': ?applianceModeSupport,
      'arn': ?arn,
      'dnsSupport': ?dnsSupport,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVpcAttachmentFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'ipv6Support': ?ipv6Support,
      'region': ?region,
      'securityGroupReferencingSupport': ?securityGroupReferencingSupport,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'transitGatewayId': ?transitGatewayId,
      'vpcId': ?vpcId,
      'vpcOwnerId': ?vpcOwnerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applianceModeSupport: pulumi.decodeOptional(
        map['applianceModeSupport'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      dnsSupport: pulumi.decodeOptional(map['dnsSupport'], pulumi.decodeString),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetVpcAttachmentFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipv6Support: pulumi.decodeOptional(
        map['ipv6Support'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      securityGroupReferencingSupport: pulumi.decodeOptional(
        map['securityGroupReferencingSupport'],
        pulumi.decodeString,
      ),
      subnetIds: pulumi.decodeOptional(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayId: pulumi.decodeOptional(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
      vpcOwnerId: pulumi.decodeOptional(map['vpcOwnerId'], pulumi.decodeString),
    );
  }
}
