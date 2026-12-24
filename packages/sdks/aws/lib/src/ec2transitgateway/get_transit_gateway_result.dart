// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_transit_gateway_filter.dart';

/// Result data returned by getTransitGateway.
class const GetTransitGatewayResult({
  /// Private Autonomous System Number (ASN) for the Amazon side of a BGP session
  final int? amazonSideAsn,

  /// EC2 Transit Gateway ARN
  final String? arn,

  /// Identifier of the default association route table
  final String? associationDefaultRouteTableId,

  /// Whether resource attachment requests are automatically accepted
  final String? autoAcceptSharedAttachments,

  /// Whether resource attachments are automatically associated with the default association route table
  final String? defaultRouteTableAssociation,

  /// Whether resource attachments automatically propagate routes to the default propagation route table
  final String? defaultRouteTablePropagation,

  /// Description of the EC2 Transit Gateway
  final String? description,

  /// Whether DNS support is enabled
  final String? dnsSupport,

  /// Whether encryption support for VPC Encryption Control is enabled.
  final String? encryptionSupport,
  final List<GetTransitGatewayFilter>? filters,

  /// EC2 Transit Gateway identifier
  final String? id,

  /// Whether Multicast support is enabled
  final String? multicastSupport,

  /// Identifier of the AWS account that owns the EC2 Transit Gateway
  final String? ownerId,

  /// Identifier of the default propagation route table
  final String? propagationDefaultRouteTableId,
  final String? region,

  /// Whether Security Group Referencing Support is enabled
  final String? securityGroupReferencingSupport,

  /// Key-value tags for the EC2 Transit Gateway
  final Map<String, String>? tags,

  /// The list of associated CIDR blocks
  final List<String>? transitGatewayCidrBlocks,

  /// Whether VPN Equal Cost Multipath Protocol support is enabled
  final String? vpnEcmpSupport,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amazonSideAsn': ?amazonSideAsn,
      'arn': ?arn,
      'associationDefaultRouteTableId': ?associationDefaultRouteTableId,
      'autoAcceptSharedAttachments': ?autoAcceptSharedAttachments,
      'defaultRouteTableAssociation': ?defaultRouteTableAssociation,
      'defaultRouteTablePropagation': ?defaultRouteTablePropagation,
      'description': ?description,
      'dnsSupport': ?dnsSupport,
      'encryptionSupport': ?encryptionSupport,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTransitGatewayFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'multicastSupport': ?multicastSupport,
      'ownerId': ?ownerId,
      'propagationDefaultRouteTableId': ?propagationDefaultRouteTableId,
      'region': ?region,
      'securityGroupReferencingSupport': ?securityGroupReferencingSupport,
      'tags': ?tags,
      'transitGatewayCidrBlocks': ?transitGatewayCidrBlocks,
      'vpnEcmpSupport': ?vpnEcmpSupport,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amazonSideAsn: pulumi.decodeOptional(
        map['amazonSideAsn'],
        pulumi.decodeInt,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      associationDefaultRouteTableId: pulumi.decodeOptional(
        map['associationDefaultRouteTableId'],
        pulumi.decodeString,
      ),
      autoAcceptSharedAttachments: pulumi.decodeOptional(
        map['autoAcceptSharedAttachments'],
        pulumi.decodeString,
      ),
      defaultRouteTableAssociation: pulumi.decodeOptional(
        map['defaultRouteTableAssociation'],
        pulumi.decodeString,
      ),
      defaultRouteTablePropagation: pulumi.decodeOptional(
        map['defaultRouteTablePropagation'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      dnsSupport: pulumi.decodeOptional(map['dnsSupport'], pulumi.decodeString),
      encryptionSupport: pulumi.decodeOptional(
        map['encryptionSupport'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetTransitGatewayFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      multicastSupport: pulumi.decodeOptional(
        map['multicastSupport'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      propagationDefaultRouteTableId: pulumi.decodeOptional(
        map['propagationDefaultRouteTableId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      securityGroupReferencingSupport: pulumi.decodeOptional(
        map['securityGroupReferencingSupport'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayCidrBlocks: pulumi.decodeOptional(
        map['transitGatewayCidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpnEcmpSupport: pulumi.decodeOptional(
        map['vpnEcmpSupport'],
        pulumi.decodeString,
      ),
    );
  }
}
